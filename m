From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memo : 0.5 -> 0.6
Date: Fri, 10 Aug 2018 07:01:13 +0000
Message-ID: <44853.c411994319@nixpkgs.nixlore.dev>
In-Reply-To: <44853@nixpkgs.nixlore.dev>
References: <44853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44853#issuecomment-411994319
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44853&attempt_id=26c007bc-4e51-4aec-a7ca-d42ff5ceb261)

Attempted: memo

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
gzipping man pages under /nix/store/ywyr4crj5pd0isigj22ylrdl8sswdl1c-memo-0.6/share/man/
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ywyr4crj5pd0isigj22ylrdl8sswdl1c-memo-0.6/bin
patching script interpreter paths in /nix/store/ywyr4crj5pd0isigj22ylrdl8sswdl1c-memo-0.6
/nix/store/ywyr4crj5pd0isigj22ylrdl8sswdl1c-memo-0.6/bin/memo: interpreter directive changed from "/bin/bash" to "/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/bash"
/nix/store/ywyr4crj5pd0isigj22ylrdl8sswdl1c-memo-0.6
```
