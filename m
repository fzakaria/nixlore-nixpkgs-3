From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Thunderbird needs backport to 17.03
Date: Fri, 09 Jun 2017 13:37:54 +0000
Message-ID: <26490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26490
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Gmail authorization got broken on Thunderbird < 52.1.0
https://bugzilla.mozilla.org/show_bug.cgi?id=1359297
https://bugzilla.mozilla.org/show_bug.cgi?id=1359297#c32
Nixpkgs master is at 52.1.1 now, while release is at 45.8.0. So Thunderbird of at least 52.1.0 should be backported to 17.03

### Steps to reproduce

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26490
