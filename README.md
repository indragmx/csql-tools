### Various Tools that can be used to manage your Cloud SQL Instances.

<ol>
  <li> **Check the Current Version of Cloud SQL Instance** </li>
This is a script to check the current version of the Cloud SQL instances and differences (in days) to the latest version in your GCP Projects.<br>
It will output in the cloud_sql_version.txt file:<br>
- Instance Name
- Current Version
- The available updated maintenance version
- Days difference between the current version and the available maintenance version update

After download, make sure to change the file mode to execute by running: chmod +x script.sh.<br>
You can download the script [here](https://github.com/indragmx/csql-tools/blob/main/csql_mw_version.sh). <br>
  
  <li>**Check Cloud SQL Backup Size**</li>
This is a script to check the Cloud SQL On Demand Backup size in your GCP Projects.<br>
2 parameters can be used to run the script:
1. -i  : Name of the Cloud SQL instance (Required)
2. -p  : The Project ID Google Cloud (Optional)
After download, make sure to change the file mode to execute by running: chmod +x script.sh.<br>
You can download the acript file [here](https://github.com/indragmx/csql-tools/blob/main/check_csql_backup_size.sh).

  <li>**Check Cloud SQL Maintenance Window**</li>
This is a script to check all of the Cloud SQL instances in the project that currently does not have maintenance window set.<br>
After download, make sure to change the file mode to execute by running: chmod +x script.sh.<br>
You can download the sh file [here](https://github.com/indragmx/csql-tools/blob/main/check_csql_mw.sh). <br>

  <li>**Check and Set the Cloud SQL Maintenance Window**</li>
The script will check all of the Cloud SQL instances in the project that currently does not have maintenance window set and then will set the maintenance window time to Week-2 on Monday at 00.00 UTC.<br>

After download, make sure to change the file mode to execute by running: chmod +x script.sh.<br>
You can download the sh file [here](https://github.com/indragmx/csql-tools/blob/main/checknset_csql_mw.sh).<br>
</ol>









