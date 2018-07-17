From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sdcc, gputils: add gputils
Date: Tue, 17 Jul 2018 16:28:00 +0000
Message-ID: <43673.c405644243@nixpkgs.nixlore.dev>
In-Reply-To: <43673@nixpkgs.nixlore.dev>
References: <43673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43673#issuecomment-405644243
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43673&attempt_id=8b68a4d2-4207-4424-ae53-ca4882c99854)

Attempted: sdcc

Partial log (click to expand)
```
shrinking /nix/store/h0jjh4fzw26aicjc2f45y8prhj4sh9sa-sdcc-3.7.0/bin/sdas390
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h0jjh4fzw26aicjc2f45y8prhj4sh9sa-sdcc-3.7.0/bin
patching script interpreter paths in /nix/store/h0jjh4fzw26aicjc2f45y8prhj4sh9sa-sdcc-3.7.0
/nix/store/h0jjh4fzw26aicjc2f45y8prhj4sh9sa-sdcc-3.7.0/share/sdcc/non-free/lib/src/pic14/libdev/mkall.sh: interpreter directive changed from "/bin/sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
/nix/store/h0jjh4fzw26aicjc2f45y8prhj4sh9sa-sdcc-3.7.0/share/sdcc/non-free/lib/src/pic16/libdev/mkmk.sh: interpreter directive changed from "/bin/sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
/nix/store/h0jjh4fzw26aicjc2f45y8prhj4sh9sa-sdcc-3.7.0/share/sdcc/non-free/lib/src/pic16/libdev/testall.sh: interpreter directive changed from "/bin/sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
/nix/store/h0jjh4fzw26aicjc2f45y8prhj4sh9sa-sdcc-3.7.0/share/sdcc/lib/src/pic16/libio/mkmk.sh: interpreter directive changed from "/bin/sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/h0jjh4fzw26aicjc2f45y8prhj4sh9sa-sdcc-3.7.0...
/nix/store/h0jjh4fzw26aicjc2f45y8prhj4sh9sa-sdcc-3.7.0
```
