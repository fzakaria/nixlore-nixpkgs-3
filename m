From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git, gpgme: use default texinfo
Date: Sat, 08 Sep 2018 23:39:27 +0000
Message-ID: <46404.c419680117@nixpkgs.nixlore.dev>
In-Reply-To: <46404@nixpkgs.nixlore.dev>
References: <46404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46404#issuecomment-419680117
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46404&attempt_id=3b8a12ab-2c9a-48bc-a686-f7eb0a3bc0e3)

Attempted: git, gpgme

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/98nnxg20qglqfv227s3a2vaa4gf4k3vx-gpgme-1.11.1-dev/lib  /nix/store/98nnxg20qglqfv227s3a2vaa4gf4k3vx-gpgme-1.11.1-dev/bin
patching script interpreter paths in /nix/store/98nnxg20qglqfv227s3a2vaa4gf4k3vx-gpgme-1.11.1-dev
/nix/store/98nnxg20qglqfv227s3a2vaa4gf4k3vx-gpgme-1.11.1-dev/bin/gpgme-config: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/98nnxg20qglqfv227s3a2vaa4gf4k3vx-gpgme-1.11.1-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/y4mrnf6siy5b19f5jdqxb26xbd09mk5p-gpgme-1.11.1-info
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/y4mrnf6siy5b19f5jdqxb26xbd09mk5p-gpgme-1.11.1-info
checking for references to /build in /nix/store/y4mrnf6siy5b19f5jdqxb26xbd09mk5p-gpgme-1.11.1-info...
/nix/store/ll9r9crnjd5hxarg21hz9nnnyr7c8il2-git-2.18.0
/nix/store/78vzgpm8gf3wfbxhs3x0aqaapmm2sz5i-gpgme-1.11.1
```
