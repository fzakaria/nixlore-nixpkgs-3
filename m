From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: oraclejdk spectre/meltdown update 8u161 -> 8u162
Date: Tue, 27 Feb 2018 17:36:44 +0000
Message-ID: <35890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35890
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

http://www.oracle.com/technetwork/security-advisory/cpujan2018-3236628.html

### Steps to reproduce

We have 8u161.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35890
