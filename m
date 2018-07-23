From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] neomutt: 20180223 -> 20180716
Date: Mon, 23 Jul 2018 19:50:44 +0000
Message-ID: <44024.c407179476@nixpkgs.nixlore.dev>
In-Reply-To: <44024@nixpkgs.nixlore.dev>
References: <44024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44024#issuecomment-407179476
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44024&attempt_id=6746c050-148d-4d0d-bc45-f8c5c3e251e7)

Attempted: neomutt

Partial log (click to expand)
```
  SMIME:             yes
  Notmuch:           yes
  Header Cache(s):   lmdb
  Lua:               no

building
build flags: -j1 -l1 SHELL=/nix/store/k5n19ccijsqdi5dwgblcck8x6b7ymlml-bash-4.4-p12/bin/bash
Makefile:21: *** target pattern contains no '%'.  Stop.
builder for '/nix/store/nljwgzvakh23dd2y4c93sx4siwlv1gib-neomutt-20180716.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/nljwgzvakh23dd2y4c93sx4siwlv1gib-neomutt-20180716.drv' failed
```
