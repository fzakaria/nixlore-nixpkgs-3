From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] neomutt: 20180223 -> 20180716
Date: Mon, 23 Jul 2018 19:25:28 +0000
Message-ID: <44024.c407172639@nixpkgs.nixlore.dev>
In-Reply-To: <44024@nixpkgs.nixlore.dev>
References: <44024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44024#issuecomment-407172639
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44024&attempt_id=2cf12a66-36d8-4dc2-9301-588bf8135d90)

Attempted: neomutt

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/7g53p533w8arh5971y3zv03irzplbhb7-neomutt-20180716/libexec  /nix/store/7g53p533w8arh5971y3zv03irzplbhb7-neomutt-20180716/bin
patching script interpreter paths in /nix/store/7g53p533w8arh5971y3zv03irzplbhb7-neomutt-20180716
/nix/store/7g53p533w8arh5971y3zv03irzplbhb7-neomutt-20180716/share/doc/neomutt/keybase/pgpverify.sh: interpreter directive changed from "/bin/sh" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/sh"
/nix/store/7g53p533w8arh5971y3zv03irzplbhb7-neomutt-20180716/share/doc/neomutt/keybase/install.sh: interpreter directive changed from "/bin/sh" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/sh"
/nix/store/7g53p533w8arh5971y3zv03irzplbhb7-neomutt-20180716/share/doc/neomutt/keybase/decrypt.sh: interpreter directive changed from "/bin/sh" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/sh"
/nix/store/7g53p533w8arh5971y3zv03irzplbhb7-neomutt-20180716/share/doc/neomutt/keybase/verify.sh: interpreter directive changed from "/bin/sh" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/sh"
/nix/store/7g53p533w8arh5971y3zv03irzplbhb7-neomutt-20180716/share/doc/neomutt/keybase/pgpdecrypt.sh: interpreter directive changed from "/bin/sh" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/sh"
/nix/store/7g53p533w8arh5971y3zv03irzplbhb7-neomutt-20180716/libexec/neomutt/smime_keys: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/l6qc2aa8vf6sxpmi7cw28nrihhmmmvp5-perl-5.24.3/bin/perl -w"
checking for references to /build in /nix/store/7g53p533w8arh5971y3zv03irzplbhb7-neomutt-20180716...
/nix/store/7g53p533w8arh5971y3zv03irzplbhb7-neomutt-20180716
```
