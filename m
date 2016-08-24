From: "dvc94ch" <dvc94ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update to chromium causes yellow boxes in the UI
Date: Wed, 24 Aug 2016 12:32:25 +0000
Message-ID: <17958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17958
X-GitHub-Login: dvc94ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

![screenshot from 2016-08-24 14-31-04](https://cloud.githubusercontent.com/assets/741807/17930604/6fb3513c-6a07-11e6-8ff0-826825a7bc8a.png)
### Steps to reproduce

nix-env -i chromium

Version 52.0.2743.116 (64-bit)
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
- Nix version: (run `nix-env --version`)
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17958
