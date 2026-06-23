:'
#!/bin/bash

# String
LOG_DIR="/Users/yomiyow/Documents/bash-scripting/logs"
APP_LOG_FILE="application.log"
SYS_LOG_FILE="system.log"

# Array
ERROR_PATTERNS=("ERROR" "FATAL" "CRITICAL")

echo "============================"
echo "Analyzing logs files"
echo "============================"

echo -e "\nList of log files updated in last 24H"
LOG_FILES=$(find "$LOG_DIR" -name "*.log" -mtime -1)
echo "$LOG_FILES"

echo -e  "\nSearching ERROR logs in application.log file"
grep "${ERROR_PATTERNS[0]}" "$LOG_DIR/$APP_LOG_FILE"

echo -e "\nNumber of ERROR logs found in application.log file"
grep -c "${ERROR_PATTERNS[0]}" "$LOG_DIR/$APP_LOG_FILE"

echo -e "\nNumber of FATAL logs found in application.log file"
grep -c "$ERROR_PATTERNS[1]" "$LOG_DIR/$APP_LOG_FILE"

echo -e "\nNumber of FATAL logs found in system.log file"
grep -c "${ERROR_PATTERNS[1]}" "$LOG_DIR/$SYS_LOG_FILE"

echo -e "\nNumber of CRITICAL logs found in system.log file"
grep -c "${ERROR_PATTERNS[2]}" "$LOG_DIR/$SYS_LOG_FILE"

echo -e "\nSearching CRITICAL logs in system.log file"
grep "${ERROR_PATTERNS[2]}" "$LOG_DIR/$SYS_LOG_FILE"
'

#!/bin/bash

# String
LOG_DIR="/Users/yomiyow/Documents/bash-scripting/logs"
# Array
ERROR_PATTERNS=("ERROR" "FATAL" "CRITICAL")
# Report
REPORT_FILE="/Users/yomiyow/Documents/bash-scripting/log-analyzis-report.txt"

echo "Analyzing log file" > $REPORT_FILE
echo "==================" >> $REPORT_FILE

echo "============================"
echo "Analyzing logs files"
echo "============================"

echo -e "\nList of log files updated in last 24H" >> $REPORT_FILE
LOG_FILES=$(find $LOG_DIR -name "*.log" -mtime -1)
echo $LOG_FILES >> $REPORT_FILE

for LOG_FILE in $LOG_FILES; do

  echo -e "\n" >> $REPORT_FILE
  echo "=================================================================================" >> $REPORT_FILE
  echo "======= $LOG_FILE =========" >> $REPORT_FILE
  echo "=================================================================================" >> $REPORT_FILE

  for PATTERN in ${ERROR_PATTERNS[@]}; do

    echo -e  "\nSearching $PATTERN logs in $LOG_FILE file" >> $REPORT_FILE
    grep $PATTERN $LOG_FILE >> $REPORT_FILE

    echo -e "\nNumber of $PATTERN logs found in $LOG_FILE file" >> $REPORT_FILE
    ERROR_COUNT=$(grep -c $PATTERN $LOG_FILE)
    echo $ERROR_COUNT >> $REPORT_FILE
  
    if [ $ERROR_COUNT -gt 10 ]; then
      echo -e "\nACTION REQUIRED: too many $PATTERN error in log $REPORT_FILE"
    fi
  done

done

echo -e "\nLog analyzis completed and report saved in: $REPORT_FILE"