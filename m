From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Flexget: 2.14.21 -> 2.15.1
Date: Wed, 10 Oct 2018 21:39:15 +0000
Message-ID: <48035.c428742146@nixpkgs.nixlore.dev>
In-Reply-To: <48035@nixpkgs.nixlore.dev>
References: <48035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48035#issuecomment-428742146
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48035&attempt_id=b57c3477-b169-4b45-8e08-5f76488c62a8)

Attempted: flexget

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nzv8ns82ax1njmkjkchrj4sbarrbgrbz-FlexGet-2.15.1
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nzv8ns82ax1njmkjkchrj4sbarrbgrbz-FlexGet-2.15.1/lib  /nix/store/nzv8ns82ax1njmkjkchrj4sbarrbgrbz-FlexGet-2.15.1/bin
patching script interpreter paths in /nix/store/nzv8ns82ax1njmkjkchrj4sbarrbgrbz-FlexGet-2.15.1
checking for references to /build in /nix/store/nzv8ns82ax1njmkjkchrj4sbarrbgrbz-FlexGet-2.15.1...
wrapping `/nix/store/nzv8ns82ax1njmkjkchrj4sbarrbgrbz-FlexGet-2.15.1/bin/flexget'...
wrapping `/nix/store/nzv8ns82ax1njmkjkchrj4sbarrbgrbz-FlexGet-2.15.1/bin/flexget-headless'...
pytestcachePhase
/nix/store/nzv8ns82ax1njmkjkchrj4sbarrbgrbz-FlexGet-2.15.1
```
