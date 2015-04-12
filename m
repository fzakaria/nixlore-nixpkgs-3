From: "sargon" <sargon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: network-manager: missing directory in etc
Date: Sun, 12 Apr 2015 15:36:08 +0000
Message-ID: <7338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7338
X-GitHub-Login: sargon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After installing network-manager, it refuses to establish any wired or wireless connection with following warning.
```
NetworkManager[6604]: <warn> couldn't save default wired connection 'Ethernet DHCP': 0 / writer.c.1061: error writing to file '/etc/NetworkManager/system-connections/Ethernet DHCP': Failed to create file '/etc/NetworkManager/system-connections/Ethernet DHCP.Y0NRWX': No such file or directory
```
Creation of /etc/NetworkManager/system-connections/ fixes the problem.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7338
