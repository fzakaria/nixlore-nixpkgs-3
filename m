From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [18.03] linux-hardened: Adjust for Linux 4.17
Date: Tue, 10 Jul 2018 10:40:49 +0000
Message-ID: <43279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43279
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Backport hardened config fixes for Linux 4.17 as a consequence of #43235.

cc @vcunat @samueldr @NeQuissimus 

Checked that `linux_latest_hardened` builds with this locally.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43279
base-commit: aec217852f228fd6f923c0d32b94d78dee4ae5dc
