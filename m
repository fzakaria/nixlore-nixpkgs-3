From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ddclient module: fix module
Date: Thu, 19 Feb 2015 04:49:32 +0000
Message-ID: <6448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6448
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- rewrite to systemd.services
- disable forking to give systemd better control
- verifiably run as ddclient user
- expose ssl option
- unset default value for dyndns server
- rename option "web" to "use" to be consistent with ddclient docs
- add descriptions
- add types to options
- clean up formatting

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6448
base-commit: a9b2dee6e6fa86fde332daf3c264a50e8613c621
