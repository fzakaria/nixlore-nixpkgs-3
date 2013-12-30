From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] network-interfaces: Add the ability to create bond devices
Date: Mon, 30 Dec 2013 11:44:35 +0000
Message-ID: <1432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1432
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch adds support for the creations of new bond devices, aggregate
pipes of physical devices for extra throughput or failover.

Additionally, add better correction at the startup of a bridge
of vlan interface (delete old, stale interfaces).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1432
base-commit: 9203b12d2cea4667c969fd2896f94bb97b753b1a
