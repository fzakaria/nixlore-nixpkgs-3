From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic: 0.8.2 -> 0.8.3
Date: Tue, 27 Feb 2018 08:00:29 +0000
Message-ID: <35833.c368778918@nixpkgs.nixlore.dev>
In-Reply-To: <35833@nixpkgs.nixlore.dev>
References: <35833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35833#issuecomment-368778918
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35833&attempt_id=84092fc1-8170-4cc8-8228-b44fcf8dfa4f)

Partial log (click to expand)
```
shrinking /nix/store/cfm91y7422sxf4vqxy69wmqd2jnxrrlb-restic-0.8.3-bin/bin/restic
cannot find section .dynamic
gzipping man pages under /nix/store/cfm91y7422sxf4vqxy69wmqd2jnxrrlb-restic-0.8.3-bin/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cfm91y7422sxf4vqxy69wmqd2jnxrrlb-restic-0.8.3-bin/bin
patching script interpreter paths in /nix/store/cfm91y7422sxf4vqxy69wmqd2jnxrrlb-restic-0.8.3-bin
checking for references to /build in /nix/store/cfm91y7422sxf4vqxy69wmqd2jnxrrlb-restic-0.8.3-bin...
cannot find section .dynamic
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
/nix/store/cfm91y7422sxf4vqxy69wmqd2jnxrrlb-restic-0.8.3-bin
```
