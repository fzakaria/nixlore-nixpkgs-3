From: "josefs" <josefs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texlive broken because mirrors are down
Date: Thu, 06 Apr 2017 15:16:47 +0000
Message-ID: <24683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24683
X-GitHub-Login: josefs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When trying to download texlive, nix fails because the mirror used to host the files is down. The mirror in question being:
lipa.ms.mff.cuni.cz

It might be a good idea to find a different, more reliable server to host the files.

### Steps to reproduce

Just try to install texlive.

## Technical details

* System: Ubuntu 16.04.2 LTS
* Nix version: 1.11.8
* Nixpkgs version: 17.09pre105057.d95fb5f2ac

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24683
