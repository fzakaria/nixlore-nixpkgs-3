From: "kristoff3r" <kristoff3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/bluetooth: add extraConfig option
Date: Fri, 03 Mar 2017 03:17:20 +0000
Message-ID: <23427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23427
X-GitHub-Login: kristoff3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I had the same problem as in issue #20377, and added /etc/bluetooth/main.conf in the bluetooth module. Looking around this looks like a kosher solution (e.g. programs.spacefm does something similar), but feedback or other suggestions are more than welcome, as this is my first attempt at a feature contribution.

###### Things done
Tested locally, and my Bose QC 35 works.


---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23427
base-commit: f5581d0221a58e1cd67fd1b1be81dc5b63bb3b3d
