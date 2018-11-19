From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epoxy: 1.5.2 -> 1.5.3
Date: Mon, 19 Nov 2018 19:47:24 +0000
Message-ID: <50773.c440019095@nixpkgs.nixlore.dev>
In-Reply-To: <50773@nixpkgs.nixlore.dev>
References: <50773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50773#issuecomment-440019095
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50773&attempt_id=411b6594-c17c-4898-99a1-6a9b13c07094)

Attempted: epoxy

Partial log (click to expand)
```
strip is /nix/store/j13c9z0z495wxdc97if8z451x53m1j25-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ggwq7972mxvff296gwl6awkrp2g1zcds-epoxy-1.5.3/lib
patching script interpreter paths in /nix/store/ggwq7972mxvff296gwl6awkrp2g1zcds-epoxy-1.5.3
checking for references to /build/ in /nix/store/ggwq7972mxvff296gwl6awkrp2g1zcds-epoxy-1.5.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/5mb89npjm12m0n54wxylj0wnp4gipjf5-epoxy-1.5.3-dev
strip is /nix/store/j13c9z0z495wxdc97if8z451x53m1j25-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5mb89npjm12m0n54wxylj0wnp4gipjf5-epoxy-1.5.3-dev/lib
patching script interpreter paths in /nix/store/5mb89npjm12m0n54wxylj0wnp4gipjf5-epoxy-1.5.3-dev
checking for references to /build/ in /nix/store/5mb89npjm12m0n54wxylj0wnp4gipjf5-epoxy-1.5.3-dev...
/nix/store/ggwq7972mxvff296gwl6awkrp2g1zcds-epoxy-1.5.3
```
