From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencolorio: use system lcms2 on aarch64
Date: Thu, 30 Aug 2018 07:09:10 +0000
Message-ID: <45682.c417213241@nixpkgs.nixlore.dev>
In-Reply-To: <45682@nixpkgs.nixlore.dev>
References: <45682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45682#issuecomment-417213241
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45682&attempt_id=93f894af-fb55-431a-aa3e-59eb7e1ecedc)

Attempted: opencolorio

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/3qxvqik1g5r0ni93jfnhfsxks8mcd5ck-opencolorio-1.1.0-bin/bin
patching script interpreter paths in /nix/store/3qxvqik1g5r0ni93jfnhfsxks8mcd5ck-opencolorio-1.1.0-bin
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rpqnfz17lb4qbpmdvyayj8kqg4g7z7iw-opencolorio-1.1.0/lib
patching script interpreter paths in /nix/store/rpqnfz17lb4qbpmdvyayj8kqg4g7z7iw-opencolorio-1.1.0
/nix/store/rpqnfz17lb4qbpmdvyayj8kqg4g7z7iw-opencolorio-1.1.0/share/ocio/setup_ocio.sh: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/4rqvwhpinzvjxyb63jcjgbafpzs3iik3-opencolorio-1.1.0-dev/lib
patching script interpreter paths in /nix/store/4rqvwhpinzvjxyb63jcjgbafpzs3iik3-opencolorio-1.1.0-dev
/nix/store/3qxvqik1g5r0ni93jfnhfsxks8mcd5ck-opencolorio-1.1.0-bin
```
