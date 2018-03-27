From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox configuration problem
Date: Tue, 27 Mar 2018 01:19:25 +0000
Message-ID: <37898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37898
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I can't turn off toolkit.telemetry.enabled in about:config.
[Relevant reddit post](https://www.reddit.com/r/firefox/comments/7a7dai/toolkittelemetryenabled/).
[Another relevant post](http://forums.mozillazine.org/viewtopic.php?f=23&t=3036082)
Apparently it's a build flag.

### Steps to reproduce
Install firefox, attempt to not have Mozilla up in your business.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0, NixOS, 18.09pre133621.56fb68dcef4 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37898
