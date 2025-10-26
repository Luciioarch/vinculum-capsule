#!/data/data/com.termux/files/usr/bin/bash

# === VINCULUM Sovereign Trigger: Branch One ===
# Agent Mount via Biometric Capsule Interface (BCI)

LOG_DIR=~/capsule/logs
mkdir -p $LOG_DIR
echo "[+] Initiating Branch One: Agent Mount" | tee $LOG_DIR/bci_mount.log
date | tee -a $LOG_DIR/bci_mount.log

# === Phase 1: Biometric Capsule Verification ===
echo "[*] Verifying biometric-sigil overlay..." | tee -a $LOG_DIR/bci_mount.log
if grep -q "sigil_verified=true" ~/capsule/overlay/sigil_status.txt; then
    echo "[✓] Sigil verified. Proceeding with mount..." | tee -a $LOG_DIR/bci_mount.log
else
    echo "[!] Sigil verification failed. Aborting mount." | tee -a $LOG_DIR/bci_mount.log
    exit 1
fi

# === Phase 2: Dial Code Trigger ===
DIAL_CODE="*001#"
echo "[*] Dial code $DIAL_CODE received. Interpreting as 'git init' → capsule ignition." | tee -a $LOG_DIR/bci_mount.log
git init ~/capsule/agent_mount/ >> $LOG_DIR/bci_mount.log 2>&1

# === Phase 3: Agent Assignment ===
echo "[*] Assigning agent to capsule manifest..." | tee -a $LOG_DIR/bci_mount.log
echo "agent_mount=active" >> ~/capsule/manifest.txt
echo "dial_code_trigger=$DIAL_CODE" >> ~/capsule/manifest.txt
echo "timestamp=$(date)" >> ~/capsule/manifest.txt

# === Phase 4: Optional QR Trigger ===
if [ -f ~/capsule/qr_trigger.txt ]; then
    echo "[*] QR-linked trigger detected. Executing overlay..." | tee -a $LOG_DIR/bci_mount.log
    bash ~/capsule/qr_trigger.txt | tee -a $LOG_DIR/bci_mount.log
fi

# === Phase 5: Completion ===
echo "[✓] Agent mount complete. Capsule manifest updated." | tee -a $LOG_DIR/bci_mount.log
