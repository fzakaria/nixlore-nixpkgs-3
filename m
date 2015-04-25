From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] openvswitch: ipsec support
Date: Sat, 25 Apr 2015 13:37:16 +0000
Message-ID: <7559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7559
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this pull request adds ipsec gre tunnel support to openvswitch by:
- patching ovs-monitor-ipsec script
- adding racoon service
- adding ovs-monitor-ipsec service

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7559
base-commit: 066d6146fc4d84848095b2633d4a82330c271121
