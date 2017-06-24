From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Live CD: memtest is missing in UEFI mode
Date: Sat, 24 Jun 2017 11:59:06 +0000
Message-ID: <26815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26815
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The NixOS live CDs / default installer media contains a memtest86+ entry when booting in BIOS mode. But it's missing when booting in UEFI mode.

Can we add memtest to the UEFI mode?


### Steps to reproduce
1. Download NixOS 17.03 iso from https://nixos.org/
2. Boot in BIOS mode, see the memtest86+ entry
2. Boot in UEFI mode, memtest86+ entry missing

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26815
