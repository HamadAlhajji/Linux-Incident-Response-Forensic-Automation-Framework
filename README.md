**Linux Incident Response & Forensic Automation Framework**

**Overview**
An automated Bash script designed to accelerate security incident response triage on Linux hosts by programmatically collecting critical artifacts, detecting anti-forensics techniques, and exporting a standardized report.

**Features**
**Artifact Collection:** Collects 5 critical categories of host data (Active processes, network connections, user histories, hidden directories, and file system timelines).
* **Anti-Forensics Detection:** Instantly flags unauthorized history wiping (`.bash_history`) and stealth directory structures.
* **Timeline Analysis:** Generates a file system timeline tracking modifications within a 24-hour window.
* **Automated Reporting:** Exports all compiled evidence into an audit-ready `forensic_report.txt` file in under 10 seconds.

**How to Run**
```bash
chmod +x incident_response.sh
sudo ./incident_response.sh
