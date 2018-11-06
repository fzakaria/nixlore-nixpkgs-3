From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg22: 2.2.10 -> 2.2.11
Date: Tue, 06 Nov 2018 15:28:03 +0000
Message-ID: <49831.c436292997@nixpkgs.nixlore.dev>
In-Reply-To: <49831@nixpkgs.nixlore.dev>
References: <49831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49831#issuecomment-436292997
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49831&attempt_id=c9dc59d1-0bf0-4b40-a8a1-5c7f6f231932)

Attempted: gnupg22

Partial log (click to expand)
```
shrinking /nix/store/lh31lbnf4jhy7cbdhrdj4gwsq2rjqb10-gnupg-2.2.11/bin/kbxutil
gzipping man pages under /nix/store/lh31lbnf4jhy7cbdhrdj4gwsq2rjqb10-gnupg-2.2.11/share/man/
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lh31lbnf4jhy7cbdhrdj4gwsq2rjqb10-gnupg-2.2.11/lib  /nix/store/lh31lbnf4jhy7cbdhrdj4gwsq2rjqb10-gnupg-2.2.11/libexec  /nix/store/lh31lbnf4jhy7cbdhrdj4gwsq2rjqb10-gnupg-2.2.11/bin  /nix/store/lh31lbnf4jhy7cbdhrdj4gwsq2rjqb10-gnupg-2.2.11/sbin
patching script interpreter paths in /nix/store/lh31lbnf4jhy7cbdhrdj4gwsq2rjqb10-gnupg-2.2.11
/nix/store/lh31lbnf4jhy7cbdhrdj4gwsq2rjqb10-gnupg-2.2.11/sbin/applygnupgdefaults: interpreter directive changed from "/bin/sh" to "/nix/store/n1kfdl37qpzh3xn6klbym1ay6xpxvmw1-bash-4.4-p23/bin/sh"
/nix/store/lh31lbnf4jhy7cbdhrdj4gwsq2rjqb10-gnupg-2.2.11/sbin/addgnupghome: interpreter directive changed from "/bin/sh" to "/nix/store/n1kfdl37qpzh3xn6klbym1ay6xpxvmw1-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/lh31lbnf4jhy7cbdhrdj4gwsq2rjqb10-gnupg-2.2.11...
moving /nix/store/lh31lbnf4jhy7cbdhrdj4gwsq2rjqb10-gnupg-2.2.11/sbin/* to /nix/store/lh31lbnf4jhy7cbdhrdj4gwsq2rjqb10-gnupg-2.2.11/bin
/nix/store/lh31lbnf4jhy7cbdhrdj4gwsq2rjqb10-gnupg-2.2.11
```
