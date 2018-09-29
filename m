From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromedriver: 2.41 -> 2.42
Date: Sat, 29 Sep 2018 19:48:30 +0000
Message-ID: <47329.c425671155@nixpkgs.nixlore.dev>
In-Reply-To: <47329@nixpkgs.nixlore.dev>
References: <47329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47329#issuecomment-425671155
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47329&attempt_id=dd97e8f7-fcb8-4021-b74f-65acd6ee7ed3)

Attempted: selendroid, selenium-server-standalone

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/mh4qdw8ywrkxg3vsyvxln6w4srxlpvjg-selendroid-standalone-0.17.0/bin
patching script interpreter paths in /nix/store/mh4qdw8ywrkxg3vsyvxln6w4srxlpvjg-selendroid-standalone-0.17.0
/nix/store/mh4qdw8ywrkxg3vsyvxln6w4srxlpvjg-selendroid-standalone-0.17.0
/nix/store/c2j55105nbq9xycy43l1zfhmqb3xv24d-selenium-server-standalone-3.6.0
```
