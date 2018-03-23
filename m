From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdds: 1.2.2 -> 1.3.1
Date: Fri, 23 Mar 2018 00:19:23 +0000
Message-ID: <37675.c375499413@nixpkgs.nixlore.dev>
In-Reply-To: <37675@nixpkgs.nixlore.dev>
References: <37675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37675#issuecomment-375499413
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37675&attempt_id=394fabe2-a9e2-4cc5-a6a6-2a0dff3b8fcd)

Attempted: mdds

Partial log (click to expand)
```
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/install -c -m 644 VERSION '/nix/store/jp8gr8naprj078nfw0hi0dnkafiywa2l-mdds-1.3.1/share/doc/mdds'
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/mkdir -p '/nix/store/jp8gr8naprj078nfw0hi0dnkafiywa2l-mdds-1.3.1/share/pkgconfig'
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/install -c -m 644 misc/mdds-1.2.pc '/nix/store/jp8gr8naprj078nfw0hi0dnkafiywa2l-mdds-1.3.1/share/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-mdds-1.3.1.drv-0/mdds-1.3.1'
make[1]: Leaving directory '/private/tmp/nix-build-mdds-1.3.1.drv-0/mdds-1.3.1'
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/jp8gr8naprj078nfw0hi0dnkafiywa2l-mdds-1.3.1/lib
patching script interpreter paths in /nix/store/jp8gr8naprj078nfw0hi0dnkafiywa2l-mdds-1.3.1
/nix/store/jp8gr8naprj078nfw0hi0dnkafiywa2l-mdds-1.3.1
```
