INPUT_FILE="computers.txt"
LOG_FILE="ping_results.log"

> "$LOG_FILE"

while IFS=$'\r\n' read -r computer || [ -n "$computer" ]; do
    if ping -n 1 "$computer" > /dev/null 2>&1; then
        echo "$(date '+%Y-%m-%d %H:%M:%S'): $computer is reachable" | tee -a "$LOG_FILE"
    else
        echo "$(date '+%Y-%m-%d %H:%M:%S'): $computer is NOT reachable" | tee -a "$LOG_FILE"
    fi
done < "$INPUT_FILE"