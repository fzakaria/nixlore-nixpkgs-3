From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutt: 1.10.0 -> 1.10.1
Date: Wed, 18 Jul 2018 17:55:19 +0000
Message-ID: <43751.c406019566@nixpkgs.nixlore.dev>
In-Reply-To: <43751@nixpkgs.nixlore.dev>
References: <43751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43751#issuecomment-406019566
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43751&attempt_id=56b6020d-f67c-459c-9c37-ed640ad43174)

Attempted: mutt

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
gzipping man pages under /nix/store/mamdslkrqwvybq5i8v925cdn31bwvnqn-mutt-1.10.1/share/man/
strip is /nix/store/8axizw5mf6dx7wip65nbkyrmlkhmjhc5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/mamdslkrqwvybq5i8v925cdn31bwvnqn-mutt-1.10.1/bin
patching script interpreter paths in /nix/store/mamdslkrqwvybq5i8v925cdn31bwvnqn-mutt-1.10.1
/nix/store/mamdslkrqwvybq5i8v925cdn31bwvnqn-mutt-1.10.1
/nix/store/mamdslkrqwvybq5i8v925cdn31bwvnqn-mutt-1.10.1/bin/flea: interpreter directive changed from "/bin/sh" to "/nix/store/mdzgfbangzw62b6cb48dg0q83sxdy12y-bash-4.4-p23/bin/sh"
/nix/store/mamdslkrqwvybq5i8v925cdn31bwvnqn-mutt-1.10.1/bin/muttbug: interpreter directive changed from "/bin/sh" to "/nix/store/mdzgfbangzw62b6cb48dg0q83sxdy12y-bash-4.4-p23/bin/sh"
/nix/store/mamdslkrqwvybq5i8v925cdn31bwvnqn-mutt-1.10.1/bin/smime_keys: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/66103yn34knil01sz58z2fk4p2ly8dw3-perl-5.24.4/bin/perl -w"
```
