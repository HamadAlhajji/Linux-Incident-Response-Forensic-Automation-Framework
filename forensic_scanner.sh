REPORT_FILE="forensic_report.txt"
{
echo "Generated On : $(date)"
echo "Investigator : Forensic Automation Framework v1.0"
echo "Target System: $(hostname) - Linux Environment"
echo "======================================================================"
echo ""

echo "[SECTION 1: SUSPICIOUS HIDDEN ARTIFACTS]"
echo "----------------------------------------------------------------------"
echo "[+] Scanning for hidden directories in user environment..."
find ~ -maxdepth 2 -type d -name ".*" ! -name "." ! -name ".." ! -name ".config" ! -name ".local" ! -name ".cache"
echo ""

echo "[SECTION 2: ANTI-FORENSICS & LOG INTEGRITY BIAS]"
echo "----------------------------------------------------------------------"
echo "[+] Analyzing .bash_history status..."
if [ -f ~/.bash_history ]; then
    size=$(stat -c%s ~/.bash_history)
    echo "    - Status: .bash_history file is PRESENT."
    echo "    - File Size: $size bytes."
    if [ $size -eq 0 ]; then
        echo "    [🚨 ALERT - CRITICAL]: History file is 0 bytes! Attacker might have wiped logs!"
    fi
else
    echo "    [🚨 ALERT - CRITICAL]: .bash_history file DOES NOT exist!"
    echo "    [ANALYSIS]: High indication of post-exploitation anti-forensics activity."
fi
echo ""

echo "[SECTION 3: TIMELINE ANALYSIS - RECENTLY MODIFIED FILES]"
echo "----------------------------------------------------------------------"
echo "[+] Identifying file system modifications in the last 24 hours..."
find ~ -mtime -1 -type f 2>/dev/null | head -n 20
echo ""
} > "$REPORT_FILE"

echo "[+] Scan completed successfully!"
echo "[+] Forensic report saved to: $(pwd)/$REPORT_FILE"
