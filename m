From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Drop way-cooler?
Date: Sat, 29 Jun 2019 06:33:29 +0000
Message-ID: <63914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63914
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Could we drop way-cooler package? I've tested it and it doesn't look like a finished product at this moment. Any users that will be against that? I'm for to re-add it once they make a new release.

Currently way-cooler is in a mass rewrite state. New version will use wlroots library instead of deprecated wlc, but what's more it will not be compatible with old version (in behaviour and Lua libraries). See https://github.com/way-cooler/way-cooler#development

cc @primeos @yrashk @miltador 

### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63914
