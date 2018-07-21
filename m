From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dejagnu: 1.6 -> 1.6.1
Date: Sat, 21 Jul 2018 08:50:47 +0000
Message-ID: <43876.c406781712@nixpkgs.nixlore.dev>
In-Reply-To: <43876@nixpkgs.nixlore.dev>
References: <43876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43876#issuecomment-406781712
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43876&attempt_id=94c45173-5726-42e9-84a8-a135c397a0a7)

Attempted: dejagnu

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ndvgpb2x3xzlzy7hxd4448xabmjxdic2-dejagnu-1.6.1
gzipping man pages under /nix/store/ndvgpb2x3xzlzy7hxd4448xabmjxdic2-dejagnu-1.6.1/share/man/
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ndvgpb2x3xzlzy7hxd4448xabmjxdic2-dejagnu-1.6.1/bin
patching script interpreter paths in /nix/store/ndvgpb2x3xzlzy7hxd4448xabmjxdic2-dejagnu-1.6.1
/nix/store/ndvgpb2x3xzlzy7hxd4448xabmjxdic2-dejagnu-1.6.1/share/dejagnu/libexec/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/sh"
/nix/store/ndvgpb2x3xzlzy7hxd4448xabmjxdic2-dejagnu-1.6.1/bin/.runtest-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/ndvgpb2x3xzlzy7hxd4448xabmjxdic2-dejagnu-1.6.1...
/nix/store/ndvgpb2x3xzlzy7hxd4448xabmjxdic2-dejagnu-1.6.1
```
