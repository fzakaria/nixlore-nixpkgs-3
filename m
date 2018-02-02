From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samtools-old: init at 0.1.19
Date: Fri, 02 Feb 2018 17:41:35 +0000
Message-ID: <34530.c362653666@nixpkgs.nixlore.dev>
In-Reply-To: <34530@nixpkgs.nixlore.dev>
References: <34530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34530#issuecomment-362653666
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34530&attempt_id=none)

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/x0kpj4bc4fxawkl7mfamgp0lkx2dd3bp-samtools-0.1.19
shrinking /nix/store/x0kpj4bc4fxawkl7mfamgp0lkx2dd3bp-samtools-0.1.19/bin/samtools
gzipping man pages under /nix/store/x0kpj4bc4fxawkl7mfamgp0lkx2dd3bp-samtools-0.1.19/share/man/
strip is /nix/store/mdyy001q67hiks0g24ra53z7ckm4jfr4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/x0kpj4bc4fxawkl7mfamgp0lkx2dd3bp-samtools-0.1.19/bin 
patching script interpreter paths in /nix/store/x0kpj4bc4fxawkl7mfamgp0lkx2dd3bp-samtools-0.1.19
checking for references to /tmp/nix-build-samtools-0.1.19.drv-0 in /nix/store/x0kpj4bc4fxawkl7mfamgp0lkx2dd3bp-samtools-0.1.19...
/nix/store/x0kpj4bc4fxawkl7mfamgp0lkx2dd3bp-samtools-0.1.19
```
