From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgnurl: 7.54.1 -> 7.61.1.
Date: Tue, 23 Oct 2018 20:19:19 +0000
Message-ID: <48792.c432403741@nixpkgs.nixlore.dev>
In-Reply-To: <48792@nixpkgs.nixlore.dev>
References: <48792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48792#issuecomment-432403741
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48792&attempt_id=800157f1-67bf-4eda-96d7-d9e85c8f3210)

Attempted: libgnurl

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/dkxcnp9swyc2zqn10p50djl1dv4mwy3b-libgnurl-7.61.1
shrinking /nix/store/dkxcnp9swyc2zqn10p50djl1dv4mwy3b-libgnurl-7.61.1/bin/gnurl
shrinking /nix/store/dkxcnp9swyc2zqn10p50djl1dv4mwy3b-libgnurl-7.61.1/lib/libgnurl.so.4.5.0
gzipping man pages under /nix/store/dkxcnp9swyc2zqn10p50djl1dv4mwy3b-libgnurl-7.61.1/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dkxcnp9swyc2zqn10p50djl1dv4mwy3b-libgnurl-7.61.1/lib  /nix/store/dkxcnp9swyc2zqn10p50djl1dv4mwy3b-libgnurl-7.61.1/bin
patching script interpreter paths in /nix/store/dkxcnp9swyc2zqn10p50djl1dv4mwy3b-libgnurl-7.61.1
/nix/store/dkxcnp9swyc2zqn10p50djl1dv4mwy3b-libgnurl-7.61.1/bin/gnurl-config: interpreter directive changed from " /bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/dkxcnp9swyc2zqn10p50djl1dv4mwy3b-libgnurl-7.61.1...
/nix/store/dkxcnp9swyc2zqn10p50djl1dv4mwy3b-libgnurl-7.61.1
```
