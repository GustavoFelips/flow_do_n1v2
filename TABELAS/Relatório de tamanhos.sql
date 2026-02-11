Para saber a QUANTIDADE DE TABELAS de cada:

select owner, count(table_name) as qtd_tabelas from dba_tables group by owner order by qtd_tabelas desc;

Quantidade de tabelas

OWNER                          QTD_TABELAS
------------------------------ -----------
TREINA                                4303
SANKHYA                               4254
TESTE                                 4118
SYS                                   1699
MDSYS                                  148
SYSTEM                                 134
ORDDATA                                 90
CTXSYS                                  54
DVSYS                                   44
GSMADMIN_INTERNAL                       43
WMSYS                                   38
XDB                                     35
LBACSYS                                 22
DBSNMP                                  20
OJVMSYS                                  6
APPQOSSYS                                5
ORDSYS                                   4
DBA_WISE                                 4
DBSFWUSER                                3
OUTLN                                    3
OLAPSYS                                  2
AUDSYS                                   1

#######################################################################################################

Somatório do tamanho DAS TABELAS de cada schema :

select owner, segment_type as tipo_objeto, sum(size_in_magabytes) as Tamanho_total_MB from (
    select
    owner, segment_type, sum(bytes)/1024/1024 size_in_magabytes
    from
    dba_segments
    group by
    owner, segment_type
) group by owner, segment_type having segment_type='TABLE' order by Tamanho_total_MB desc;

OWNER                          TIPO_OBJETO        TAMANHO_TOTAL_MB
------------------------------ ------------------ ----------------
SYS                            TABLE                     1882,1875
SANKHYA                        TABLE                      1047,375
TREINA                         TABLE                           358
TESTE                          TABLE                      263,1875
MDSYS                          TABLE                        16,625
DBA_WISE                       TABLE                       14,6875
XDB                            TABLE                        4,1875
WMSYS                          TABLE                         1,875
DVSYS                          TABLE                           1,5
CTXSYS                         TABLE                             1
SYSTEM                         TABLE                         0,625
ORDDATA                        TABLE                        0,4375
GSMADMIN_INTERNAL              TABLE                         0,375
LBACSYS                        TABLE                          0,25
ORDSYS                         TABLE                        0,1875
OJVMSYS                        TABLE                        0,1875
DBSNMP                         TABLE                        0,0625

#############################################################################

Tamanho total dos schemas, englobando TODOS OS OBJETOS:

select owner, sum(size_in_magabytes) as Tamanho_total_MB from (
    select
    owner, segment_type, sum(bytes)/1024/1024 size_in_magabytes
    from
    dba_segments
    group by
    owner, segment_type
) group by owner order by Tamanho_total_MB desc;

OWNER                          TAMANHO_TOTAL_MB
------------------------------ ----------------
SYS                                   5221,9375
SANKHYA                                 3260,25
TREINA                                  905,375
TESTE                                   761,625
XDB                                     91,6875
MDSYS                                   91,6875
AUDSYS                                  51,1875
DBA_WISE                                14,9375
WMSYS                                    7,3125
DVSYS                                    4,5625
CTXSYS                                    2,875
SYSTEM                                      1,5
ORDDATA                                  1,3125
GSMADMIN_INTERNAL                         1,125
ORDSYS                                    0,375
OJVMSYS                                   0,375
LBACSYS                                  0,3125
DBSNMP                                   0,1875

#########################################################################

Maiores tabelas (Acima de 1mb) dos maiores schemas: 

col owner for a10
col tabela for a40 

SELECT owner, segment_name AS tabela, bytes / 1024 / 1024 AS tamanho_mb
FROM dba_segments WHERE segment_type = 'TABLE' and owner = 'SANKHYA' and bytes / 1024 / 1024 >= 1 order by owner, tamanho_mb desc;

OWNER      TABELA                                   TAMANHO_MB
---------- ---------------------------------------- ----------
SANKHYA    TSILGT                                          456
SANKHYA    TSIESTATSERVICO                                  60
SANKHYA    TSIREGMOD                                        42
SANKHYA    TSIPARLGT                                        27
SANKHYA    TGFMDELOG                                        26
SANKHYA    TGFDFEER                                         22
SANKHYA    TFSFILE                                          19
SANKHYA    TGFCAB                                           15
SANKHYA    TGFFIN                                           13
SANKHYA    TGFIXN                                           12
SANKHYA    DDL_LOG                                          10
SANKHYA    TGFMDEMSGS                                        9
SANKHYA    TGFITE                                            8
SANKHYA    TSIACM                                            8
SANKHYA    AD_TEMP_CODINSTACAO3                              8
SANKHYA    TSIOBCLOG                                         8
SANKHYA    TGFMLG                                            8
SANKHYA    AD_TEMP_CODINSTALACAO                             7
SANKHYA    AD_TEMP_PARCANP                                   7
SANKHYA    TSILOGID                                          7
SANKHYA    TGFDIN                                            6
SANKHYA    TC_TGFFIN                                         5
SANKHYA    TSISESSAOITERACAO                                 5
SANKHYA    TSICFG                                            5
SANKHYA    TSISEREVT                                         4
SANKHYA    TDDCAM_RP_4_17B52                                 4
SANKHYA    TSIRLG                                            4
SANKHYA    TDDCAM                                            4
SANKHYA    TDDCAM_RP_4_18B23                                 4
SANKHYA    TDDCAM_RP_4_17B93                                 4
SANKHYA    TDDCAM_RP_4_27B145                                4
SANKHYA    TDDCAM_RP_4_28B130                                4
SANKHYA    TDDCAM_RP_4_29B62                                 4
SANKHYA    TMDFMG                                            4
SANKHYA    TDDCAM_RP_4_30B67                                 4
SANKHYA    TDDCAM_RP_4_30B59                                 4
SANKHYA    TDDCAM_RP_4_30B35                                 4
SANKHYA    TDDCAM_RP_4_30B86                                 4
SANKHYA    TC_TGFCAB                                         3
SANKHYA    TGFNFE                                            3
SANKHYA    TGFLIV_EXC                                        3
SANKHYA    TSSPCT                                            3
SANKHYA    TSILIB                                            2
SANKHYA    TDDPCO_RP_4_17B52                                 2
SANKHYA    TGFMGC                                            2
SANKHYA    TCBPLR                                            2
SANKHYA    TGFNCM                                            2
SANKHYA    TSISEREVTRES                                      2
SANKHYA    TSIERF                                            2
SANKHYA    TDDOPC                                            2
SANKHYA    TDDPCO_RP_4_18B23                                 2
SANKHYA    TGFPAR                                            2
SANKHYA    TDDPCO                                            2
SANKHYA    BIN$LXxTUgBA2pXgY2UQZQrXAA==$0                    2
SANKHYA    TDDPCO_RP_4_17B93                                 2
SANKHYA    TDDPCO_RP_4_30B86                                 2
SANKHYA    TDDOPC_RP_4_30B86                                 2
SANKHYA    AD_FINOLD                                         2
SANKHYA    AD_BKP_TGFFIN                                     2
SANKHYA    TDDPCO_RP_4_27B145                                2
SANKHYA    TDDPCO_RP_4_28B130                                2
SANKHYA    TDDPCO_RP_4_29B62                                 2
SANKHYA    TGFMDFE                                           2
SANKHYA    TGFEMDF                                           2
SANKHYA    TFPCRIEVE                                         2
SANKHYA    TGFPRO                                            2
SANKHYA    TGFCSZ                                            2
SANKHYA    TMSNOTAS                                          2
SANKHYA    TMSAVERBHIST                                      2
SANKHYA    TDDOPC_RP_4_30B67                                 2
SANKHYA    TDDPCO_RP_4_30B67                                 2
SANKHYA    TDDOPC_RP_4_30B59                                 2
SANKHYA    TDDPCO_RP_4_30B59                                 2
SANKHYA    TDDOPC_RP_4_30B35                                 2
SANKHYA    TDDPCO_RP_4_30B35                                 2
SANKHYA    TDDOPC_RP_4_29B62                                 1
SANKHYA    TGFMBC                                            1
SANKHYA    TDDOPC_RP_4_28B130                                1
SANKHYA    TDDPER                                            1
SANKHYA    TDDOPC_RP_4_27B145                                1


SELECT owner, segment_name AS tabela, bytes / 1024 / 1024 AS tamanho_mb
FROM dba_segments WHERE segment_type = 'TABLE' and owner = 'TREINA' and bytes / 1024 / 1024 >= 1 order by owner, tamanho_mb desc;

OWNER      TABELA                                   TAMANHO_MB
---------- ---------------------------------------- ----------
TREINA     TSIREGMOD                                        34
TREINA     TSIPARLGT                                        25
TREINA     TFSFILE                                          21
TREINA     TSILGT                                           13
TREINA     TGFMLG                                           13
TREINA     DDL_LOG                                          12
TREINA     TSIESTATSERVICO                                  11
TREINA     AD_TEMP_PARCANP                                   7
TREINA     TSILOGID                                          6
TREINA     TDDCAM_RP_4_28B130                                4
TREINA     TDDCAM_RP_4_17B52                                 4
TREINA     TDDCAM_RP_4_27B145                                4
TREINA     TDDCAM_RP_4_30B35                                 4
TREINA     TDDCAM_RP_4_17B93                                 4
TREINA     TDDCAM_RP_4_30B86                                 4
TREINA     TDDCAM_RP_4_30B59                                 4
TREINA     TDDCAM_RP_4_30B67                                 4
TREINA     TDDCAM                                            4
TREINA     TDDCAM_RP_4_29B62                                 4
TREINA     TDDCAM_RP_4_30B135                                4
TREINA     TDDCAM_RP_4_18B23                                 4
TREINA     TDDCAM_RP_4_30B140                                4
TREINA     TGFMDEMSGS                                        3
TREINA     TSSPCT                                            3
TREINA     TDDOPC_RP_4_30B35                                 2
TREINA     TDDPCO_RP_4_30B67                                 2
TREINA     TDDOPC_RP_4_30B67                                 2
TREINA     TDDPCO_RP_4_30B140                                2
TREINA     TDDPCO_RP_4_30B135                                2
TREINA     TDDPCO_RP_4_18B23                                 2
TREINA     TDDPCO_RP_4_17B52                                 2
TREINA     TDDPCO_RP_4_29B62                                 2
TREINA     TDDPCO_RP_4_27B145                                2
TREINA     TDDPCO                                            2
TREINA     TDDOPC_RP_4_30B59                                 2
TREINA     TDDOPC                                            2
TREINA     TGFNCM                                            2
TREINA     TDDPCO_RP_4_30B35                                 2
TREINA     TDDPCO_RP_4_30B59                                 2
TREINA     TCBPLR                                            2
TREINA     TDDPCO_RP_4_17B93                                 2
TREINA     TDDPCO_RP_4_28B130                                2
TREINA     TDDPCO_RP_4_30B86                                 2
TREINA     TDDOPC_RP_4_30B86                                 2
TREINA     TDDOPC_RP_4_30B140                                2
TREINA     TSICFG                                            2
TREINA     TFPCRIEVE                                         2
TREINA     TSIACM                                            2
TREINA     TDDOPC_RP_4_30B135                                2
TREINA     TGFIXN                                            1
TREINA     TDDOPC_RP_4_27B145                                1
TREINA     TDDOPC_RP_4_28B130                                1
TREINA     TDDOPC_RP_4_29B62                                 1


SELECT owner, segment_name AS tabela, bytes / 1024 / 1024 AS tamanho_mb
FROM dba_segments WHERE segment_type = 'TABLE' and owner = 'TESTE' and bytes / 1024 / 1024 >= 1 order by owner, tamanho_mb desc;

OWNER      TABELA                                   TAMANHO_MB
---------- ---------------------------------------- ----------
TESTE      TFSFILE                                          21
TESTE      TSIREGMOD                                        20
TESTE      TGFMDEMSGS                                       17
TESTE      TSIPARLGT                                        15
TESTE      TSIESTATSERVICO                                   7
TESTE      DDL_LOG                                           6
TESTE      TDDCAM_RP_4_31B63                                 4
TESTE      TDDCAM_RP_4_28B130                                4
TESTE      TDDCAM_RP_4_31B65                                 4
TESTE      TDDCAM_RP_4_17B93                                 4
TESTE      TDDCAM                                            4
TESTE      TDDCAM_RP_4_29B62                                 4
TESTE      TDDCAM_RP_4_31B61                                 4
TESTE      TDDCAM_RP_4_30B35                                 4
TESTE      TDDCAM_RP_4_18B23                                 4
TESTE      TDDCAM_RP_4_27B145                                4
TESTE      TDDCAM_RP_4_17B52                                 4
TESTE      TDDCAM_RP_4_30B134                                4
TESTE      TSSPCT                                            3
TESTE      TDDOPC_RP_4_30B134                                2
TESTE      TFPCRIEVE                                         2
TESTE      TDDPCO_RP_4_29B62                                 2
TESTE      TDDPCO_RP_4_28B130                                2
TESTE      TDDPCO_RP_4_27B145                                2
TESTE      TDDOPC                                            2
TESTE      TDDPCO_RP_4_30B35                                 2
TESTE      TDDOPC_RP_4_30B35                                 2
TESTE      TGFNCM                                            2
TESTE      TCBPLR                                            2
TESTE      TSILGT                                            2
TESTE      TDDPCO_RP_4_17B52                                 2
TESTE      TDDPCO_RP_4_18B23                                 2
TESTE      TDDPCO                                            2
TESTE      TDDPCO_RP_4_31B65                                 2
TESTE      TDDPCO_RP_4_17B93                                 2
TESTE      TDDOPC_RP_4_31B65                                 2
TESTE      TDDPCO_RP_4_31B63                                 2
TESTE      TDDOPC_RP_4_31B61                                 2
TESTE      TDDPCO_RP_4_31B61                                 2
TESTE      TDDPCO_RP_4_30B134                                2
TESTE      TDDOPC_RP_4_31B63                                 2
TESTE      TDDOPC_RP_4_28B130                                1
TESTE      TDDOPC_RP_4_27B145                                1
TESTE      TDDOPC_RP_4_29B62                                 1


