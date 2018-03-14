From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glm: fix darwin build
Date: Wed, 14 Mar 2018 18:41:52 +0000
Message-ID: <37000.c373132276@nixpkgs.nixlore.dev>
In-Reply-To: <37000@nixpkgs.nixlore.dev>
References: <37000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37000#issuecomment-373132276
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37000&attempt_id=446027c2-5ad0-40f6-a4cc-1c4af5d56a33)

Attempted: glm

Partial log (click to expand)
```
Patching '/nix/store/r16mprimbvf20xqshhr9cj6fw1kwxb0n-glm-0.9.8.5/lib/pkgconfig/glm.pc' includedir to output /nix/store/r16mprimbvf20xqshhr9cj6fw1kwxb0n-glm-0.9.8.5
shrinking RPATHs of ELF executables and libraries in /nix/store/r16mprimbvf20xqshhr9cj6fw1kwxb0n-glm-0.9.8.5
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/r16mprimbvf20xqshhr9cj6fw1kwxb0n-glm-0.9.8.5/lib
patching script interpreter paths in /nix/store/r16mprimbvf20xqshhr9cj6fw1kwxb0n-glm-0.9.8.5
checking for references to /build in /nix/store/r16mprimbvf20xqshhr9cj6fw1kwxb0n-glm-0.9.8.5...
shrinking RPATHs of ELF executables and libraries in /nix/store/v9xm4gah9vqsfn6zm5h1gw7fv87jnzdh-glm-0.9.8.5-doc
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/v9xm4gah9vqsfn6zm5h1gw7fv87jnzdh-glm-0.9.8.5-doc
checking for references to /build in /nix/store/v9xm4gah9vqsfn6zm5h1gw7fv87jnzdh-glm-0.9.8.5-doc...
```
