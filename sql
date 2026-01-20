"IMPORTANT QUERIES"

--------------------------------------------------

Used to set the policy context for an Oracle E-Business Suite application:

exec mo_global.set_policy_context('S',103)

--------------------------------------------------
Query to find RDF File Path:

SELECT
APPLICATION_NAME
,'$'||BASEPATH||'/'||'reports/US'  Reports_Path
,EXECUTION_FILE_NAME
FROM APPS.FND_EXECUTABLES_VL A,
APPS.FND_APPLICATION_VL B
WHERE EXECUTION_METHOD_CODE='P'
AND A.APPLICATION_ID=B.APPLICATION_ID
AND EXECUTION_FILE_NAME ='FILENAME' --Pass ur RDF file name

--------------------------------------------------
Query to get Application Short Name

SELECT fa.application_short_name
FROM fnd_application fa
    ,fnd_application_tl fat
WHERE fa.application_id = fat.application_id
  AND fat.language = USERENV('LANG')
  AND fat.application_name = 'Mannai Corp Ltd';

--------------------------------------------------

Query to find Responsibility for the Concurrent Program:

SELECT frt.responsibility_name,
               frg.request_group_name,
               frg.description
  FROM fnd_request_groups frg
             ,fnd_request_group_units frgu
             ,fnd_concurrent_programs fcp
             ,fnd_concurrent_programs_tl fcpt
             ,fnd_responsibility_tl frt
             ,fnd_responsibility frs
 WHERE frgu.unit_application_id = fcp.application_id
 AND   frgu.request_unit_id = fcp.concurrent_program_id
 AND   frg.request_group_id = frgu.request_group_id
 AND   frg.application_id = frgu.application_id
 AND   fcpt.source_lang = USERENV('LANG')
 AND   fcp.application_id = fcpt.application_id
 AND   fcp.concurrent_program_id = fcpt.concurrent_program_id
 AND   frs.application_id = frt.application_id
 AND   frs.responsibility_id = frt.responsibility_id
 AND   frt.source_lang = USERENV('LANG')
 AND   frs.request_group_id = frg.request_group_id
 AND   frs.application_id = frg.application_id
 AND   fcp.concurrent_program_name = <shortname>
 AND   fcpt.user_concurrent_program_name LIKE <User concurrent program>

--------------------------------------------------
Query to get the Instance Cloned Date:

SELECT TO_CHAR(RESETLOGS_TIME,'DD-MON-RRRR HH12:MI:SS') AS INT_CLONED_DATE FROM V$DATABASE

--------------------------------------------------
OAF IMP CMD's
1. Importer CMD
UAT
java oracle.jrad.tools.xml.importer.XMLImporter $JAVA_TOP/mict/oracle/apps/xxcs/project/profile/webui/ProjectProfilePG.xml -rootdir $JAVA_TOP -username apps -password UatApp#s23 -dbconnection "(DESCRIPTION=(FAILOVER=yes)(LOAD_BALANCE=yes)(ADDRESS_LIST=(ADDRESS=(PROTOCOL=TCP)(HOST=172.18.161.127)(PORT=1521))(ADDRESS=(PROTOCOL=TCP)(HOST=172.18.161.128)(PORT=1521))(ADDRESS=(PROTOCOL=TCP)(HOST=172.18.161.129)(PORT=1521)))(CONNECT_DATA=(SERVICE_NAME=ebs_EBSUAT)))"

DEV:
java oracle.jrad.tools.xml.importer.XMLImporter $JAVA_TOP/xxcoc/oracle/apps/per/selfservice/webui/UploadDocReviewPG.xml -rootdir $JAVA_TOP -username apps -password Apps321 -dbconnection "(DESCRIPTION=(ADDRESS=(PROTOCOL=tcp)(HOST=ebsndevdb01.mannaicorp.com.qa)(PORT=1531))(CONNECT_DATA=(SERVICE_NAME=ebs_EBSDEV)))"

2. Generate and register the custom JAR

STEP1 : cd $JAVA_TOP
STEP2 : zip -r customall.zip $JAVA_TOP/mict/oracle/apps/xxcs/project
STEP3 : adjava oracle.apps.ad.jri.adjmx -areas $JAVA_TOP/customall.zip -outputFile $JAVA_TOP/customall.jar -jar $CONTEXT_NAME 1 CUST jarsigner
STEP4 : adcgnjar (provide APPS USERNAME & PASSWORD)

--------------------------------------------------
Syntax for direct connection Report Builder:

username/password@host:port/service_name
--------------------------------------------------
FNDLOAD Scripts to download and Upload Oracle EBS Reports from one Instance to another

#DOWNLOAD FNDLOAD Script for Concurrent Program
FNDLOAD apps/apps  O Y DOWNLOAD $FND_TOP/patch/115/import/afcpprog.lct ADLQSTKUTLRPT.ldt PROGRAM APPLICATION_SHORT_NAME="XXADLQ" CONCURRENT_PROGRAM_NAME="ADLQSTKUTLRPT"

#Upload FNDLOAD Script for Concurrent Program
FNDLOAD apps/apps  O Y UPLOAD $FND_TOP/patch/115/import/afcpprog.lct ADLQSTKUTLRPT.ldt

#DOWNLOAD FNDLOAD Script for Data Defination and Template
FNDLOAD apps/apps 0 Y DOWNLOAD $XDO_TOP/patch/115/import/xdotmpl.lct ADLQSTKUTLRPT_TEMP.ldt XDO_DS_DEFINITIONS APPLICATION_SHORT_NAME= "XXADLQ" DATA_SOURCE_CODE="ADLQSTKUTLRPT" TMPL_APP_SHORT_NAME= "XXADLQ" TEMPLATE_CODE="ADLQSTKUTLRPT"

#Upload FNDLOAD Script for Data Defination and Template
FNDLOAD apps/apps O Y UPLOAD $XDO_TOP/patch/115/import/xdotmpl.lct ADLQSTKUTLRPT_TEMP.ldt

vlog link: https://enodeas.com/fndload-commands-in-oracle-apps/

--------------------------------------------------
