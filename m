From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grv: init at 0.1.0
Date: Thu, 01 Feb 2018 01:19:50 +0000
Message-ID: <34481.c362126696@nixpkgs.nixlore.dev>
In-Reply-To: <34481@nixpkgs.nixlore.dev>
References: <34481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34481#issuecomment-362126696
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34481&attempt_id=e8f44f62-1dc6-4aa4-a580-cb0bd5396179)

Partial log (click to expand)
```
shrinking /nix/store/va294pn3y9bw5fjbr5qr8b37brgmny11-grv-0.1.0-bin/bin/grv
strip is /nix/store/mdyy001q67hiks0g24ra53z7ckm4jfr4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/va294pn3y9bw5fjbr5qr8b37brgmny11-grv-0.1.0-bin/bin 
patching script interpreter paths in /nix/store/va294pn3y9bw5fjbr5qr8b37brgmny11-grv-0.1.0-bin
checking for references to /tmp/nix-build-grv-0.1.0.drv-0 in /nix/store/va294pn3y9bw5fjbr5qr8b37brgmny11-grv-0.1.0-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/b51br42ycjvq7l34566ncwsys8bxnayi-grv-0.1.0
strip is /nix/store/mdyy001q67hiks0g24ra53z7ckm4jfr4-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/b51br42ycjvq7l34566ncwsys8bxnayi-grv-0.1.0
checking for references to /tmp/nix-build-grv-0.1.0.drv-0 in /nix/store/b51br42ycjvq7l34566ncwsys8bxnayi-grv-0.1.0...
/nix/store/va294pn3y9bw5fjbr5qr8b37brgmny11-grv-0.1.0-bin
```
