From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rawtherapee-git: outdated, can it be removed?
Date: Tue, 05 Dec 2017 11:09:53 +0000
Message-ID: <32337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32337
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

[rawtherapee-git](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/graphics/rawtherapee/dev.nix) hasn't received an update in well above a year since it has been introduced. The stable version [rawtherapee](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/graphics/rawtherapee/default.nix) has received multiple updates in the same timeframe - and ships are more recent version.

Additionally the current `-git` version which is marked as `dev` is breaking on newer gcc versions. (see #31747)

So I am asking the maintainers (@viric @jcumming @2chilled @the-kenny) (or anyone else with "authority"):
 - Can the `-git` version can be removed?
 - Or: Will it receive updates?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32337
