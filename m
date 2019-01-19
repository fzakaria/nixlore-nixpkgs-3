From: "witkamp" <witkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gcc-arm-embedded broken MANPATH
Date: Sat, 19 Jan 2019 00:20:34 +0000
Message-ID: <54291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54291
X-GitHub-Login: witkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
gcc manpages are not available in MANPATH.

### Steps to reproduce
    nix-env -i gcc-arm-embedded
    man arm-none-eabi-gcc


## Technical details
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.2.0, macOS 10.14.2`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(witkamp): `"nixpkgs-18.09pre153492.0b471f71fad"`
 - nixpkgs: `/Users/witkamp/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54291
