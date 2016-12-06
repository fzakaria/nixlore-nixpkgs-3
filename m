From: "savannidgerinel" <savannidgerinel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: icu_54_1 package does not compile
Date: Tue, 06 Dec 2016 21:52:44 +0000
Message-ID: <20954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20954
X-GitHub-Login: savannidgerinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The icu_54_1 package fails to compile at the patching step. Some of the patches issue warnings, others fail completely.

### Steps to reproduce

Install icu_54_1: `nix-env -iA nixos.icu_54_1`. The build process will fail.

## Technical details

* System: NixOS: 16.09
* Nix version: 1.11.4
* Nixpkgs version: 16.09.1202.2a97055

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20954
