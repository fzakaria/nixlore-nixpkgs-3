From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palp: Add darwin support
Date: Thu, 09 Aug 2018 19:37:13 +0000
Message-ID: <44829.c411872387@nixpkgs.nixlore.dev>
In-Reply-To: <44829@nixpkgs.nixlore.dev>
References: <44829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44829#issuecomment-411872387
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44829&attempt_id=833d7212-1a31-48f0-a668-fbc11db0be41)

Attempted: palp

Partial log (click to expand)
```
shrinking /nix/store/qkwxwkjv2g5vxygrmc6kzcl82zgz4v31-palp-6d-2.1/bin/mori-6d.x
shrinking /nix/store/qkwxwkjv2g5vxygrmc6kzcl82zgz4v31-palp-6d-2.1/bin/nef-6d.x
shrinking /nix/store/qkwxwkjv2g5vxygrmc6kzcl82zgz4v31-palp-6d-2.1/bin/cws-6d.x
shrinking /nix/store/qkwxwkjv2g5vxygrmc6kzcl82zgz4v31-palp-6d-2.1/bin/class-6d.x
shrinking /nix/store/qkwxwkjv2g5vxygrmc6kzcl82zgz4v31-palp-6d-2.1/bin/poly-6d.x
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qkwxwkjv2g5vxygrmc6kzcl82zgz4v31-palp-6d-2.1/bin
patching script interpreter paths in /nix/store/qkwxwkjv2g5vxygrmc6kzcl82zgz4v31-palp-6d-2.1
checking for references to /build in /nix/store/qkwxwkjv2g5vxygrmc6kzcl82zgz4v31-palp-6d-2.1...
/nix/store/qkwxwkjv2g5vxygrmc6kzcl82zgz4v31-palp-6d-2.1
```
