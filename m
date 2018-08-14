From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] redshift/geoclue/localtime: progress in fixing agent confusion
Date: Tue, 14 Aug 2018 15:10:52 +0000
Message-ID: <44820.c412906581@nixpkgs.nixlore.dev>
In-Reply-To: <44820@nixpkgs.nixlore.dev>
References: <44820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44820#issuecomment-412906581
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44820&attempt_id=8fff5e94-e299-449a-ad96-6c7d4e144de7)

Attempted: geoclue2

Partial log (click to expand)
```
checking for references to /build in /nix/store/lpgimzzvf0xkn2pancp4pgpr7lgw3xyq-geoclue-2.4.12...
shrinking RPATHs of ELF executables and libraries in /nix/store/hvl2z9j3q7kjnf0z8pl44q36y9vlc0q4-geoclue-2.4.12-dev
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hvl2z9j3q7kjnf0z8pl44q36y9vlc0q4-geoclue-2.4.12-dev/lib
patching script interpreter paths in /nix/store/hvl2z9j3q7kjnf0z8pl44q36y9vlc0q4-geoclue-2.4.12-dev
checking for references to /build in /nix/store/hvl2z9j3q7kjnf0z8pl44q36y9vlc0q4-geoclue-2.4.12-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/8h8dfd5pxwp6avjfn0y9gbj3m472afjj-geoclue-2.4.12-devdoc
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/8h8dfd5pxwp6avjfn0y9gbj3m472afjj-geoclue-2.4.12-devdoc
checking for references to /build in /nix/store/8h8dfd5pxwp6avjfn0y9gbj3m472afjj-geoclue-2.4.12-devdoc...
```
