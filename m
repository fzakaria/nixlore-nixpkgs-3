From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutt/neomutt: work around S/MIME issues with `application/pgp-encrypted`
Date: Tue, 27 Nov 2018 22:11:51 +0000
Message-ID: <50927.c442237365@nixpkgs.nixlore.dev>
In-Reply-To: <50927@nixpkgs.nixlore.dev>
References: <50927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50927#issuecomment-442237365
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50927&attempt_id=57d03621-8dee-4560-995d-847dea03c8c3)

Attempted: neomutt

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/mqzi5wj70p1h4bck10g33hkdqjygv7aq-neomutt-20180716/libexec  /nix/store/mqzi5wj70p1h4bck10g33hkdqjygv7aq-neomutt-20180716/bin
patching script interpreter paths in /nix/store/mqzi5wj70p1h4bck10g33hkdqjygv7aq-neomutt-20180716
/nix/store/mqzi5wj70p1h4bck10g33hkdqjygv7aq-neomutt-20180716/libexec/neomutt/smime_keys: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/nv50smxc219sc49cwgvp0fi9w172y1b4-perl-5.28.0/bin/perl -w"
/nix/store/mqzi5wj70p1h4bck10g33hkdqjygv7aq-neomutt-20180716/share/doc/neomutt/keybase/verify.sh: interpreter directive changed from "/bin/sh" to "/nix/store/bpspdmsl0yys24gs70flsvcw3wcnl7lx-bash-4.4-p23/bin/sh"
/nix/store/mqzi5wj70p1h4bck10g33hkdqjygv7aq-neomutt-20180716/share/doc/neomutt/keybase/pgpverify.sh: interpreter directive changed from "/bin/sh" to "/nix/store/bpspdmsl0yys24gs70flsvcw3wcnl7lx-bash-4.4-p23/bin/sh"
/nix/store/mqzi5wj70p1h4bck10g33hkdqjygv7aq-neomutt-20180716/share/doc/neomutt/keybase/pgpdecrypt.sh: interpreter directive changed from "/bin/sh" to "/nix/store/bpspdmsl0yys24gs70flsvcw3wcnl7lx-bash-4.4-p23/bin/sh"
/nix/store/mqzi5wj70p1h4bck10g33hkdqjygv7aq-neomutt-20180716/share/doc/neomutt/keybase/install.sh: interpreter directive changed from "/bin/sh" to "/nix/store/bpspdmsl0yys24gs70flsvcw3wcnl7lx-bash-4.4-p23/bin/sh"
/nix/store/mqzi5wj70p1h4bck10g33hkdqjygv7aq-neomutt-20180716/share/doc/neomutt/keybase/decrypt.sh: interpreter directive changed from "/bin/sh" to "/nix/store/bpspdmsl0yys24gs70flsvcw3wcnl7lx-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/mqzi5wj70p1h4bck10g33hkdqjygv7aq-neomutt-20180716...
/nix/store/mqzi5wj70p1h4bck10g33hkdqjygv7aq-neomutt-20180716
```
