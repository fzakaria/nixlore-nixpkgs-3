From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dep: 0.4.1 -> 0.5.0
Date: Thu, 26 Jul 2018 09:08:31 +0000
Message-ID: <44113.c408030950@nixpkgs.nixlore.dev>
In-Reply-To: <44113@nixpkgs.nixlore.dev>
References: <44113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44113#issuecomment-408030950
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44113&attempt_id=4cc93b15-5749-4a2f-800d-2fec749d7a8b)

Attempted: dep

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5r10vb5m0s03n3kvnrhfhd9lgmjwa4h6-dep-0.5.0-bin
shrinking /nix/store/5r10vb5m0s03n3kvnrhfhd9lgmjwa4h6-dep-0.5.0-bin/bin/dep
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5r10vb5m0s03n3kvnrhfhd9lgmjwa4h6-dep-0.5.0-bin/bin
patching script interpreter paths in /nix/store/5r10vb5m0s03n3kvnrhfhd9lgmjwa4h6-dep-0.5.0-bin
checking for references to /build in /nix/store/5r10vb5m0s03n3kvnrhfhd9lgmjwa4h6-dep-0.5.0-bin...
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
/nix/store/5r10vb5m0s03n3kvnrhfhd9lgmjwa4h6-dep-0.5.0-bin
```
