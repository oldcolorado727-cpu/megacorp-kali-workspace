# 🛡️ Megacorp Simulation: Persistent Lab Workspace

An Infrastructure-as-Code (IaC) blueprint deployed to provision a standardized, persistent offensive security workspace on a Lenovo ThinkPad T490.

## 🛠️ Design Features
* **Multi-Architecture Support:** Built from the official `kali-rolling` baseline.
* **State Persistence:** Named-container runtime structure prevents data loss upon exit.
* **Network Privileges:** Configured with `--privileged` runtime parameters to allow raw network scanning (`nmap`).
