From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sudo must be owned by uid 0 and have the setuid bit set
Date: Fri, 17 Feb 2017 19:18:50 +0000
Message-ID: <22914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22914
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The sudo binary doesn't have an setuid bit that it needs to be useful.
Could be because of the pcap wrappers merge.


### Steps to reproduce
Install sudo, try to run it.


## Technical details

* System: 17.03pre101267.a9584c9 (Gorilla)
* Nix version: nix-env (Nix) 1.11.6
* Nixpkgs version: 17.03pre101267.a9584c9

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22914
