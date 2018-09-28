From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nethack cross
Date: Fri, 28 Sep 2018 22:45:04 +0000
Message-ID: <47023.c425586425@nixpkgs.nixlore.dev>
In-Reply-To: <47023@nixpkgs.nixlore.dev>
References: <47023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47023#issuecomment-425586425
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47023&attempt_id=1c00b367-3d66-4f00-9455-21daa3070788)

Attempted: pkgsCross.raspberryPi.nethack, nethack-x11, nethack-qt, nethack

Partial log (click to expand)
```
shrinking /nix/store/66c8m92lawqdbc51wvqd95fks15fmn1n-nethack-3.6.1-armv6l-unknown-linux-gnueabihf/games/lib/nethackdir/recover
armv6l-unknown-linux-gnueabihf-strip is /nix/store/d49yh2v3rrvvr4784bwpfn4v1c32zzy4-armv6l-unknown-linux-gnueabihf-binutils-2.30/bin/armv6l-unknown-linux-gnueabihf-strip
stripping (with command armv6l-unknown-linux-gnueabihf-strip and flags -S) in /nix/store/66c8m92lawqdbc51wvqd95fks15fmn1n-nethack-3.6.1-armv6l-unknown-linux-gnueabihf/libexec  /nix/store/66c8m92lawqdbc51wvqd95fks15fmn1n-nethack-3.6.1-armv6l-unknown-linux-gnueabihf/bin
patching script interpreter paths in /nix/store/66c8m92lawqdbc51wvqd95fks15fmn1n-nethack-3.6.1-armv6l-unknown-linux-gnueabihf
/nix/store/66c8m92lawqdbc51wvqd95fks15fmn1n-nethack-3.6.1-armv6l-unknown-linux-gnueabihf/games/nethack: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/66c8m92lawqdbc51wvqd95fks15fmn1n-nethack-3.6.1-armv6l-unknown-linux-gnueabihf...
/nix/store/66c8m92lawqdbc51wvqd95fks15fmn1n-nethack-3.6.1-armv6l-unknown-linux-gnueabihf
/nix/store/lws1gm8rrhzxjzj3ns2hxj9cb7qvx8nm-nethack-x11-3.6.1
/nix/store/2cyvgy35wvshq92114vf1jjxbflxp71q-nethack-qt-3.6.1
/nix/store/p7m951vwd2479imgj6in41azr7raa7r2-nethack-3.6.1
```
