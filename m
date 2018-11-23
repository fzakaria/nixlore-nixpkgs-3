From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsjail: 2.7 -> 2.8
Date: Fri, 23 Nov 2018 23:46:34 +0000
Message-ID: <50973.c441330478@nixpkgs.nixlore.dev>
In-Reply-To: <50973@nixpkgs.nixlore.dev>
References: <50973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50973#issuecomment-441330478
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50973&attempt_id=c28be030-0297-4fdc-a38f-8ad6a2baf81d)

Attempted: nsjail

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5swg4sy3w0g0h0pdrksdkzzhfl50q63p-nsjail-2.8
shrinking /nix/store/5swg4sy3w0g0h0pdrksdkzzhfl50q63p-nsjail-2.8/bin/nsjail
gzipping man pages under /nix/store/5swg4sy3w0g0h0pdrksdkzzhfl50q63p-nsjail-2.8/share/man/
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5swg4sy3w0g0h0pdrksdkzzhfl50q63p-nsjail-2.8/bin
patching script interpreter paths in /nix/store/5swg4sy3w0g0h0pdrksdkzzhfl50q63p-nsjail-2.8
checking for references to /build in /nix/store/5swg4sy3w0g0h0pdrksdkzzhfl50q63p-nsjail-2.8...
/nix/store/5swg4sy3w0g0h0pdrksdkzzhfl50q63p-nsjail-2.8
```
