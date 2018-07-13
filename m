From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mytetra: 1.42.2 -> 1.43.27
Date: Fri, 13 Jul 2018 07:03:59 +0000
Message-ID: <43462.c404745550@nixpkgs.nixlore.dev>
In-Reply-To: <43462@nixpkgs.nixlore.dev>
References: <43462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43462#issuecomment-404745550
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43462&attempt_id=130118f5-8e6f-4527-9862-7cb507d27547)

Attempted: mytetra

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l6s8axrva46z46mzd3qgvv26vi8138ch-mytetra-1.43.27
shrinking /nix/store/l6s8axrva46z46mzd3qgvv26vi8138ch-mytetra-1.43.27/bin/mytetra
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l6s8axrva46z46mzd3qgvv26vi8138ch-mytetra-1.43.27/bin 
patching script interpreter paths in /nix/store/l6s8axrva46z46mzd3qgvv26vi8138ch-mytetra-1.43.27
checking for references to /tmp/nix-build-mytetra-1.43.27.drv-0 in /nix/store/l6s8axrva46z46mzd3qgvv26vi8138ch-mytetra-1.43.27...
postPatchMkspecs
postPatchMkspecs
/nix/store/l6s8axrva46z46mzd3qgvv26vi8138ch-mytetra-1.43.27
```
