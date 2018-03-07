From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile: Fix cross more, including 1.8
Date: Wed, 07 Mar 2018 00:38:01 +0000
Message-ID: <36399.c370980563@nixpkgs.nixlore.dev>
In-Reply-To: <36399@nixpkgs.nixlore.dev>
References: <36399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36399#issuecomment-370980563
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36399&attempt_id=489bf2a6-ef57-46b6-a5f9-4204b8822636)

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/qb8sgkl2r0kfs4mhb801v4vl4agkpgpp-guile-2.2.3
/nix/store/qb8sgkl2r0kfs4mhb801v4vl4agkpgpp-guile-2.2.3/bin/.guile-snarf-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/1kpsj1lp668c2jjp7nvmxgyy9051izq6-bash-4.4-p12/bin/sh"
/nix/store/qb8sgkl2r0kfs4mhb801v4vl4agkpgpp-guile-2.2.3/bin/guild: interpreter directive changed from "/bin/sh" to "/nix/store/1kpsj1lp668c2jjp7nvmxgyy9051izq6-bash-4.4-p12/bin/sh"
/nix/store/qb8sgkl2r0kfs4mhb801v4vl4agkpgpp-guile-2.2.3/bin/guile-config: interpreter directive changed from "/bin/sh" to "/nix/store/1kpsj1lp668c2jjp7nvmxgyy9051izq6-bash-4.4-p12/bin/sh"
strip is /nix/store/3cpk3n0gj67283n3qhc3qi74zgzadxv6-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/k9z4l8s1p975nil13hax7mx93pz7k6gy-guile-2.2.3-dev/lib
patching script interpreter paths in /nix/store/k9z4l8s1p975nil13hax7mx93pz7k6gy-guile-2.2.3-dev
strip is /nix/store/3cpk3n0gj67283n3qhc3qi74zgzadxv6-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/hd9g8ibm5a1x4gi6bhhw3zvljncghxrq-guile-2.2.3-info
/nix/store/qb8sgkl2r0kfs4mhb801v4vl4agkpgpp-guile-2.2.3
```
