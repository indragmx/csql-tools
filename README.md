### Various Tools that can be used to manage your Cloud SQL Instances.

<ol>
  <li><strong>Check the Current Version of Cloud SQL Instance</strong></li>
This is a script to check the current version of the Cloud SQL instances and differences (in days) to the latest version in your GCP Projects.<br>
It will output in the cloud_sql_version.txt file:<br>
- Instance Name<br>
- Current Version<br>
- The available updated maintenance version<br>
- Days difference between the current version and the available maintenance version update<br>
<br>
After download, make sure to change the file mode to execute by running: chmod +x script.sh.<br>
You can download these script file <a href="https://github.com/indragmx/csql-tools/blob/main/csql_mw_version.sh">CSQL Maintenance Version</a> <br><br><br>
  
  <li><strong>Check Cloud SQL Backup Size</strong></li>
This is a script to check the Cloud SQL On Demand Backup size in your GCP Projects.<br>
2 parameters can be used to run the script:<br>
1. -i  : Name of the Cloud SQL instance (Required)<br>
2. -p  : The Project ID Google Cloud (Optional)<br>
After download, make sure to change the file mode to execute by running: chmod +x script.sh.<br>
You can download these script file <a href="https://github.com/indragmx/csql-tools/blob/main/check_csql_backup_size.sh">CSQL Backup Size</a><br><br><br>

  <li><strong>Check Cloud SQL Maintenance Window</strong></li>
This is a script to check all of the Cloud SQL instances in the project that currently does not have maintenance window set.<br>
After download, make sure to change the file mode to execute by running: chmod +x script.sh.<br>
You can download these script file <a href="https://github.com/indragmx/csql-tools/blob/main/check_csql_mw.sh">CSQL Check Maintenance Window</a><br><br><br>

  <li><strong>Check and Set the Cloud SQL Maintenance Window</strong></li>
The script will check all of the Cloud SQL instances in the project that currently does not have maintenance window set and then will set the maintenance window time to Week-2 on Monday at 00.00 UTC.<br>

After download, make sure to change the file mode to execute by running: chmod +x script.sh.<br>
You can download the script file <a href="https://github.com/indragmx/csql-tools/blob/main/checknset_csql_mw.sh">CSQL Check and Set Maintenance Window</a><br><br><br>
</ol>
