From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: 20180622 -> 20180716
Date: Wed, 18 Jul 2018 17:07:35 +0000
Message-ID: <43747.c406005259@nixpkgs.nixlore.dev>
In-Reply-To: <43747@nixpkgs.nixlore.dev>
References: <43747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43747#issuecomment-406005259
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43747&attempt_id=ae55eb1a-d01d-4a77-a3bc-f413242a43d4)

Attempted: neomutt

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/174x32am1x8i3v0gb1czllp73z9xqy9x-neomutt-20180716/libexec  /nix/store/174x32am1x8i3v0gb1czllp73z9xqy9x-neomutt-20180716/bin
patching script interpreter paths in /nix/store/174x32am1x8i3v0gb1czllp73z9xqy9x-neomutt-20180716
/nix/store/174x32am1x8i3v0gb1czllp73z9xqy9x-neomutt-20180716/share/doc/neomutt/keybase/pgpverify.sh: interpreter directive changed from "/bin/sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
/nix/store/174x32am1x8i3v0gb1czllp73z9xqy9x-neomutt-20180716/share/doc/neomutt/keybase/install.sh: interpreter directive changed from "/bin/sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
/nix/store/174x32am1x8i3v0gb1czllp73z9xqy9x-neomutt-20180716/share/doc/neomutt/keybase/decrypt.sh: interpreter directive changed from "/bin/sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
/nix/store/174x32am1x8i3v0gb1czllp73z9xqy9x-neomutt-20180716/share/doc/neomutt/keybase/verify.sh: interpreter directive changed from "/bin/sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
/nix/store/174x32am1x8i3v0gb1czllp73z9xqy9x-neomutt-20180716/share/doc/neomutt/keybase/pgpdecrypt.sh: interpreter directive changed from "/bin/sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
/nix/store/174x32am1x8i3v0gb1czllp73z9xqy9x-neomutt-20180716/libexec/neomutt/smime_keys: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/7dn8rrvjmigv13wgzlmgdg2l4m6q6bwx-perl-5.24.4/bin/perl -w"
checking for references to /build in /nix/store/174x32am1x8i3v0gb1czllp73z9xqy9x-neomutt-20180716...
/nix/store/174x32am1x8i3v0gb1czllp73z9xqy9x-neomutt-20180716
```
