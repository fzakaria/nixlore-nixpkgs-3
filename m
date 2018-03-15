From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sassc: 3.4.8 -> 3.5.0
Date: Thu, 15 Mar 2018 13:37:31 +0000
Message-ID: <37106.c373378025@nixpkgs.nixlore.dev>
In-Reply-To: <37106@nixpkgs.nixlore.dev>
References: <37106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37106#issuecomment-373378025
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37106&attempt_id=a28f6c06-24de-4063-a3d5-25b3472b62e3)

Attempted: sassc

Partial log (click to expand)
```
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/mkdir -p '/nix/store/sjb6a735vh6adyqmipi1b6y0q0dz1c55-sassc-3.5.0/bin'
  /nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash ./libtool   --mode=install /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c sassc '/nix/store/sjb6a735vh6adyqmipi1b6y0q0dz1c55-sassc-3.5.0/bin'
libtool: install: /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c sassc /nix/store/sjb6a735vh6adyqmipi1b6y0q0dz1c55-sassc-3.5.0/bin/sassc
make[1]: Nothing to be done for 'install-data-am'.
make[1]: Leaving directory '/private/tmp/nix-build-sassc-3.5.0.drv-0/sassc-3.5.0'
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/sjb6a735vh6adyqmipi1b6y0q0dz1c55-sassc-3.5.0/bin
patching script interpreter paths in /nix/store/sjb6a735vh6adyqmipi1b6y0q0dz1c55-sassc-3.5.0
/nix/store/sjb6a735vh6adyqmipi1b6y0q0dz1c55-sassc-3.5.0
```
