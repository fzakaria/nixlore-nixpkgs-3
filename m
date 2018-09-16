From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipfs-migrator: 6 -> 7
Date: Sun, 16 Sep 2018 18:37:41 +0000
Message-ID: <46747.c421810308@nixpkgs.nixlore.dev>
In-Reply-To: <46747@nixpkgs.nixlore.dev>
References: <46747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46747#issuecomment-421810308
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46747&attempt_id=c4f53026-1240-41cf-b410-abb90a2093a5)

Attempted: ipfs-migrator

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/40rmhfplg71jhrjw1frh1s0gq571agzn-ipfs-migrator-7-bin/bin
patching script interpreter paths in /nix/store/40rmhfplg71jhrjw1frh1s0gq571agzn-ipfs-migrator-7-bin
checking for references to /build in /nix/store/40rmhfplg71jhrjw1frh1s0gq571agzn-ipfs-migrator-7-bin...
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
/nix/store/40rmhfplg71jhrjw1frh1s0gq571agzn-ipfs-migrator-7-bin
```
