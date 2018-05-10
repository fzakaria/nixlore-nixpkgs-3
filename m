From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fontconfig, misc A/V packages: No crossAttrs
Date: Thu, 10 May 2018 06:30:09 +0000
Message-ID: <40275.c387965005@nixpkgs.nixlore.dev>
In-Reply-To: <40275@nixpkgs.nixlore.dev>
References: <40275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40275#issuecomment-387965005
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40275&attempt_id=0915aef6-0b90-4c92-ab02-7f04a3991da7)

Attempted: fontconfig

Partial log (click to expand)
```
shrinking /nix/store/rkdncmybh27bpas37w7ky38jfx8p9dsh-fontconfig-2.12.6-lib/lib/libfontconfig.so.1.10.1
strip is /nix/store/3j464112pjp8gym60b88glvl2kmsn0ph-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rkdncmybh27bpas37w7ky38jfx8p9dsh-fontconfig-2.12.6-lib/lib
patching script interpreter paths in /nix/store/rkdncmybh27bpas37w7ky38jfx8p9dsh-fontconfig-2.12.6-lib
checking for references to /build in /nix/store/rkdncmybh27bpas37w7ky38jfx8p9dsh-fontconfig-2.12.6-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/6ybn98nmw7gs0jhdw1bc6gl2f1famfwb-fontconfig-2.12.6
strip is /nix/store/3j464112pjp8gym60b88glvl2kmsn0ph-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/6ybn98nmw7gs0jhdw1bc6gl2f1famfwb-fontconfig-2.12.6
checking for references to /build in /nix/store/6ybn98nmw7gs0jhdw1bc6gl2f1famfwb-fontconfig-2.12.6...
/nix/store/lq3y7979qhjkacyggjpy7d7a15md8rz5-fontconfig-2.12.6-bin
```
