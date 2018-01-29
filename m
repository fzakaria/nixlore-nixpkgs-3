From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano: 2.9.2 -> 2.9.3
Date: Mon, 29 Jan 2018 17:20:46 +0000
Message-ID: <34389.r92284028@nixpkgs.nixlore.dev>
In-Reply-To: <34389@nixpkgs.nixlore.dev>
References: <34389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34389#pullrequestreview-92284028
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34389)

Partial log (click to expand)
```
shrinking /nix/store/d0nd67mchk5hp0n8yw1m1pvaw1ky728i-nano-2.9.3/bin/nano
gzipping man pages under /nix/store/d0nd67mchk5hp0n8yw1m1pvaw1ky728i-nano-2.9.3/share/man/
strip is /nix/store/mdyy001q67hiks0g24ra53z7ckm4jfr4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/d0nd67mchk5hp0n8yw1m1pvaw1ky728i-nano-2.9.3/bin 
patching script interpreter paths in /nix/store/d0nd67mchk5hp0n8yw1m1pvaw1ky728i-nano-2.9.3
checking for references to /tmp/nix-build-nano-2.9.3.drv-0 in /nix/store/d0nd67mchk5hp0n8yw1m1pvaw1ky728i-nano-2.9.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/qzy0m62j3mcpghcd0c977j6rncjps8cg-nano-2.9.3-info
strip is /nix/store/mdyy001q67hiks0g24ra53z7ckm4jfr4-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/qzy0m62j3mcpghcd0c977j6rncjps8cg-nano-2.9.3-info
checking for references to /tmp/nix-build-nano-2.9.3.drv-0 in /nix/store/qzy0m62j3mcpghcd0c977j6rncjps8cg-nano-2.9.3-info...
```
