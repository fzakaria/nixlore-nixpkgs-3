From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crispy-doom: init at 5.2
Date: Mon, 06 Aug 2018 07:16:50 +0000
Message-ID: <44536.c410611452@nixpkgs.nixlore.dev>
In-Reply-To: <44536@nixpkgs.nixlore.dev>
References: <44536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44536#issuecomment-410611452
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44536&attempt_id=b8dc7546-bbc8-402b-ab8f-7d5a74162d5e)

Attempted: crispyDoom

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
 /nix/store/gv40kn2pfzwmqzwlinl18qr3464xs83m-coreutils-8.29/bin/mkdir -p '/nix/store/dikcj459cgy3mcz36fw7546z46wlghfs-crispy-doom-5.2/share/doc/crispy-doom/../crispy-doom'
 /nix/store/gv40kn2pfzwmqzwlinl18qr3464xs83m-coreutils-8.29/bin/install -c -m 644 COPYING.md README.md README.Music.md NEWS.md PHILOSOPHY.md ChangeLog NOT-BUGS.md '/nix/store/dikcj459cgy3mcz36fw7546z46wlghfs-crispy-doom-5.2/share/doc/crispy-doom/../crispy-doom'
make[2]: Leaving directory '/private/tmp/nix-build-crispy-doom-5.2.drv-0/crispy-doom-crispy-doom-5.2'
make[1]: Leaving directory '/private/tmp/nix-build-crispy-doom-5.2.drv-0/crispy-doom-crispy-doom-5.2'
post-installation fixup
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/dikcj459cgy3mcz36fw7546z46wlghfs-crispy-doom-5.2/bin
patching script interpreter paths in /nix/store/dikcj459cgy3mcz36fw7546z46wlghfs-crispy-doom-5.2
/nix/store/dikcj459cgy3mcz36fw7546z46wlghfs-crispy-doom-5.2
```
