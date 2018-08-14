From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flint: Add darwin support
Date: Tue, 14 Aug 2018 08:12:33 +0000
Message-ID: <45004.c412791106@nixpkgs.nixlore.dev>
In-Reply-To: <45004@nixpkgs.nixlore.dev>
References: <45004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45004#issuecomment-412791106
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45004&attempt_id=2f809bd5-4564-400f-8a53-1fcaf5c6bc76)

Attempted: flint

Partial log (click to expand)
```
cp flintxx/*.h "/nix/store/v7x70y4vgika90ln45la8r239dd0z1dq-flint-2.5.2/include/flint/flintxx"
cp *xx.h "/nix/store/v7x70y4vgika90ln45la8r239dd0z1dq-flint-2.5.2/include/flint"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v7x70y4vgika90ln45la8r239dd0z1dq-flint-2.5.2
shrinking /nix/store/v7x70y4vgika90ln45la8r239dd0z1dq-flint-2.5.2/lib/libflint.so.13.5.2
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v7x70y4vgika90ln45la8r239dd0z1dq-flint-2.5.2/lib
patching script interpreter paths in /nix/store/v7x70y4vgika90ln45la8r239dd0z1dq-flint-2.5.2
checking for references to /build in /nix/store/v7x70y4vgika90ln45la8r239dd0z1dq-flint-2.5.2...
/nix/store/v7x70y4vgika90ln45la8r239dd0z1dq-flint-2.5.2
```
