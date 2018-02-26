From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: fix smime_keys openssl path, closes #35654
Date: Mon, 26 Feb 2018 22:46:10 +0000
Message-ID: <35656.c368678420@nixpkgs.nixlore.dev>
In-Reply-To: <35656@nixpkgs.nixlore.dev>
References: <35656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35656#issuecomment-368678420
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35656&attempt_id=0bdd78ff-f022-46e4-a0ac-6bd54fd5043d)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/g9xici3axdlrgam7p6qbmxmbp9g99wy1-neomutt-20180223/libexec  /nix/store/g9xici3axdlrgam7p6qbmxmbp9g99wy1-neomutt-20180223/bin
patching script interpreter paths in /nix/store/g9xici3axdlrgam7p6qbmxmbp9g99wy1-neomutt-20180223
/nix/store/g9xici3axdlrgam7p6qbmxmbp9g99wy1-neomutt-20180223/libexec/neomutt/smime_keys: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/g1naqig0jxakwmf8688d95xfm8xch4dm-perl-5.24.3/bin/perl -w"
/nix/store/g9xici3axdlrgam7p6qbmxmbp9g99wy1-neomutt-20180223/share/doc/neomutt/keybase/verify.sh: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/g9xici3axdlrgam7p6qbmxmbp9g99wy1-neomutt-20180223/share/doc/neomutt/keybase/pgpverify.sh: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/g9xici3axdlrgam7p6qbmxmbp9g99wy1-neomutt-20180223/share/doc/neomutt/keybase/pgpdecrypt.sh: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/g9xici3axdlrgam7p6qbmxmbp9g99wy1-neomutt-20180223/share/doc/neomutt/keybase/install.sh: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/g9xici3axdlrgam7p6qbmxmbp9g99wy1-neomutt-20180223/share/doc/neomutt/keybase/decrypt.sh: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/g9xici3axdlrgam7p6qbmxmbp9g99wy1-neomutt-20180223...
/nix/store/g9xici3axdlrgam7p6qbmxmbp9g99wy1-neomutt-20180223
```
