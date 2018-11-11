From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dosbox: 0.74 -> 0.74-2
Date: Sun, 11 Nov 2018 03:02:13 +0000
Message-ID: <50216.c437639694@nixpkgs.nixlore.dev>
In-Reply-To: <50216@nixpkgs.nixlore.dev>
References: <50216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50216#issuecomment-437639694
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50216&attempt_id=d7fdf3e4-9385-4a1f-a220-a1ec0c1c7a6b)

Attempted: SDL_sound, dosbox

Partial log (click to expand)
```
make[2]: Entering directory '/private/tmp/nix-build-dosbox-0.74-2.drv-0/dosbox-0.74-2'
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-dosbox-0.74-2.drv-0/dosbox-0.74-2'
make[1]: Leaving directory '/private/tmp/nix-build-dosbox-0.74-2.drv-0/dosbox-0.74-2'
post-installation fixup
gzipping man pages under /nix/store/g5dvd9fg608q72ilwxbxg6nxmj82qvgn-dosbox-0.74-2/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/g5dvd9fg608q72ilwxbxg6nxmj82qvgn-dosbox-0.74-2/bin
patching script interpreter paths in /nix/store/g5dvd9fg608q72ilwxbxg6nxmj82qvgn-dosbox-0.74-2
```
