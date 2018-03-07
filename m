From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runc: 1.0.0rc4 -> 1.0.0rc5
Date: Wed, 07 Mar 2018 22:10:56 +0000
Message-ID: <36455.c371303209@nixpkgs.nixlore.dev>
In-Reply-To: <36455@nixpkgs.nixlore.dev>
References: <36455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36455#issuecomment-371303209
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36455&attempt_id=2bd8374e-f86e-49b1-bd32-5706df34dd9a)

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4zcwyv8glrjvrx66qyv8nfxw0n0bjg1p-runc-1.0.0-rc5/bin 
patching script interpreter paths in /nix/store/4zcwyv8glrjvrx66qyv8nfxw0n0bjg1p-runc-1.0.0-rc5
checking for references to /tmp/nix-build-runc-1.0.0-rc5.drv-0 in /nix/store/4zcwyv8glrjvrx66qyv8nfxw0n0bjg1p-runc-1.0.0-rc5...
shrinking RPATHs of ELF executables and libraries in /nix/store/qb2k6fxhf58fh72rm6d7z9bhd2y0iswd-runc-1.0.0-rc5-man
gzipping man pages under /nix/store/qb2k6fxhf58fh72rm6d7z9bhd2y0iswd-runc-1.0.0-rc5-man/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/qb2k6fxhf58fh72rm6d7z9bhd2y0iswd-runc-1.0.0-rc5-man
checking for references to /tmp/nix-build-runc-1.0.0-rc5.drv-0 in /nix/store/qb2k6fxhf58fh72rm6d7z9bhd2y0iswd-runc-1.0.0-rc5-man...
/nix/store/4zcwyv8glrjvrx66qyv8nfxw0n0bjg1p-runc-1.0.0-rc5
```
