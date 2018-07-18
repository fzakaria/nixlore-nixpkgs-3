From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: 20180622 -> 20180716
Date: Wed, 18 Jul 2018 17:08:24 +0000
Message-ID: <43747.c406005494@nixpkgs.nixlore.dev>
In-Reply-To: <43747@nixpkgs.nixlore.dev>
References: <43747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43747#issuecomment-406005494
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43747&attempt_id=9a7f2b51-0a4c-4010-a5f0-d91ea6a902e7)

Attempted: neomutt

Partial log (click to expand)
```
strip is /nix/store/8axizw5mf6dx7wip65nbkyrmlkhmjhc5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/7a6kdhzn8rrrvqjfd2ivpg1v453war4r-neomutt-20180716/libexec  /nix/store/7a6kdhzn8rrrvqjfd2ivpg1v453war4r-neomutt-20180716/bin
patching script interpreter paths in /nix/store/7a6kdhzn8rrrvqjfd2ivpg1v453war4r-neomutt-20180716
/nix/store/7a6kdhzn8rrrvqjfd2ivpg1v453war4r-neomutt-20180716/libexec/neomutt/smime_keys: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/66103yn34knil01sz58z2fk4p2ly8dw3-perl-5.24.4/bin/perl -w"
/nix/store/7a6kdhzn8rrrvqjfd2ivpg1v453war4r-neomutt-20180716/share/doc/neomutt/keybase/decrypt.sh: interpreter directive changed from "/bin/sh" to "/nix/store/mdzgfbangzw62b6cb48dg0q83sxdy12y-bash-4.4-p23/bin/sh"
/nix/store/7a6kdhzn8rrrvqjfd2ivpg1v453war4r-neomutt-20180716/share/doc/neomutt/keybase/install.sh: interpreter directive changed from "/bin/sh" to "/nix/store/mdzgfbangzw62b6cb48dg0q83sxdy12y-bash-4.4-p23/bin/sh"
/nix/store/7a6kdhzn8rrrvqjfd2ivpg1v453war4r-neomutt-20180716/share/doc/neomutt/keybase/pgpdecrypt.sh: interpreter directive changed from "/bin/sh" to "/nix/store/mdzgfbangzw62b6cb48dg0q83sxdy12y-bash-4.4-p23/bin/sh"
/nix/store/7a6kdhzn8rrrvqjfd2ivpg1v453war4r-neomutt-20180716/share/doc/neomutt/keybase/pgpverify.sh: interpreter directive changed from "/bin/sh" to "/nix/store/mdzgfbangzw62b6cb48dg0q83sxdy12y-bash-4.4-p23/bin/sh"
/nix/store/7a6kdhzn8rrrvqjfd2ivpg1v453war4r-neomutt-20180716/share/doc/neomutt/keybase/verify.sh: interpreter directive changed from "/bin/sh" to "/nix/store/mdzgfbangzw62b6cb48dg0q83sxdy12y-bash-4.4-p23/bin/sh"
/nix/store/7a6kdhzn8rrrvqjfd2ivpg1v453war4r-neomutt-20180716
```
