From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VisualVM has font issues
Date: Wed, 11 Apr 2018 18:27:17 +0000
Message-ID: <38793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38793
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

This is nearly identical to the issue to #29151, so maybe a fix similar to  #29634 will fix the issue. (Also, visualvm probably needs a version bump to the 1.4.x line).

### Steps to reproduce

Start `visualvm`


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.13.0-38-generic, Ubuntu, 16.04.3 LTS (Xenial Xerus)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(brandon): `"nixos-18.09pre133621.56fb68dcef4, nixpkgs-18.09pre133809.695897f799a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/brandon/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38793
