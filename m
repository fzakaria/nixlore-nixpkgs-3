From: "ben0x539" <ben0x539@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: evolution can't load settings/accounts
Date: Sat, 25 Mar 2017 19:08:14 +0000
Message-ID: <24333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24333
X-GitHub-Login: ben0x539
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

evolution prompts me to set up my accounts when I start it. They're already set up tho.

There's a dozen or so of this message on stderr:

> (evolution:28541): dconf-WARNING **: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files

### Steps to reproduce

I dunno, have previously used evolution and try to use it in present-day nixos, maybe with gnome not installed or something.

## Technical details

17.09pre104379.6e0b727 (Hummingbird)
nix-env (Nix) 1.11.8

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24333
