From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kind: init at 2ae73f8e
Date: Sat, 06 Oct 2018 11:56:29 +0000
Message-ID: <47967.c427568097@nixpkgs.nixlore.dev>
In-Reply-To: <47967@nixpkgs.nixlore.dev>
References: <47967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47967#issuecomment-427568097
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47967&attempt_id=78499cdf-e391-4a97-a041-c1d54911eb9a)

Attempted: kind

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3lly4rp1rqhkc1grnfbfcxch36f69ng3-kind-20181003-2ae73f8-bin
shrinking /nix/store/3lly4rp1rqhkc1grnfbfcxch36f69ng3-kind-20181003-2ae73f8-bin/bin/kind
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3lly4rp1rqhkc1grnfbfcxch36f69ng3-kind-20181003-2ae73f8-bin/bin
patching script interpreter paths in /nix/store/3lly4rp1rqhkc1grnfbfcxch36f69ng3-kind-20181003-2ae73f8-bin
checking for references to /build in /nix/store/3lly4rp1rqhkc1grnfbfcxch36f69ng3-kind-20181003-2ae73f8-bin...
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
/nix/store/3lly4rp1rqhkc1grnfbfcxch36f69ng3-kind-20181003-2ae73f8-bin
```
