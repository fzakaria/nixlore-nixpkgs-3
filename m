From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-buildtools: upgrade to 2018-10-11
Date: Fri, 12 Oct 2018 13:43:22 +0000
Message-ID: <48243.c429330127@nixpkgs.nixlore.dev>
In-Reply-To: <48243@nixpkgs.nixlore.dev>
References: <48243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48243#issuecomment-429330127
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48243&attempt_id=e72c0226-94dc-48fb-ab57-7c5a3ef62288)

Attempted: bazel-buildtools

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/xclh8pcqzdhnazx8c1psg5hbk9pm4zwx-bazel-buildtools-unstable-2018-10-11-bin/bin
patching script interpreter paths in /nix/store/xclh8pcqzdhnazx8c1psg5hbk9pm4zwx-bazel-buildtools-unstable-2018-10-11-bin
checking for references to /build in /nix/store/xclh8pcqzdhnazx8c1psg5hbk9pm4zwx-bazel-buildtools-unstable-2018-10-11-bin...
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
/nix/store/xclh8pcqzdhnazx8c1psg5hbk9pm4zwx-bazel-buildtools-unstable-2018-10-11-bin
```
