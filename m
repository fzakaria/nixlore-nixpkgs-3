From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Init libbraiding and libhomfly
Date: Sun, 05 Aug 2018 15:02:51 +0000
Message-ID: <44506.c410526071@nixpkgs.nixlore.dev>
In-Reply-To: <44506@nixpkgs.nixlore.dev>
References: <44506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44506#issuecomment-410526071
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44506&attempt_id=ee8fa14b-aa6f-4dc5-a84c-6746bf5feb00)

Attempted: libbraiding, libhomfly

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-libbraiding-1.0.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-libbraiding-1.0.drv-0/source'
post-installation fixup
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vlyfivr340rggxsdavl9rzv1w3rd9b27-libbraiding-1.0/lib
patching script interpreter paths in /nix/store/vlyfivr340rggxsdavl9rzv1w3rd9b27-libbraiding-1.0
/nix/store/vlyfivr340rggxsdavl9rzv1w3rd9b27-libbraiding-1.0
/nix/store/8pjm89w9srhd78im5qj6zynzzj6d6cgb-llibhomfly-1.02r5
```
