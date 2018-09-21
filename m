From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virglrenderer: 0.6.0 -> 0.7.0
Date: Fri, 21 Sep 2018 20:35:40 +0000
Message-ID: <47150.c423663115@nixpkgs.nixlore.dev>
In-Reply-To: <47150@nixpkgs.nixlore.dev>
References: <47150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47150#issuecomment-423663115
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47150&attempt_id=8786bedd-0149-462f-8ff0-a4c2ca3e1a39)

Attempted: virglrenderer

Partial log (click to expand)
```
make[1]: Leaving directory '/build/virglrenderer-0.7.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6rn8rmda9slyfx7i9kmipiyh6n5qd60m-virglrenderer-0.7.0
shrinking /nix/store/6rn8rmda9slyfx7i9kmipiyh6n5qd60m-virglrenderer-0.7.0/bin/virgl_test_server
shrinking /nix/store/6rn8rmda9slyfx7i9kmipiyh6n5qd60m-virglrenderer-0.7.0/lib/libvirglrenderer.so.0.2.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6rn8rmda9slyfx7i9kmipiyh6n5qd60m-virglrenderer-0.7.0/lib  /nix/store/6rn8rmda9slyfx7i9kmipiyh6n5qd60m-virglrenderer-0.7.0/bin
patching script interpreter paths in /nix/store/6rn8rmda9slyfx7i9kmipiyh6n5qd60m-virglrenderer-0.7.0
checking for references to /build in /nix/store/6rn8rmda9slyfx7i9kmipiyh6n5qd60m-virglrenderer-0.7.0...
/nix/store/6rn8rmda9slyfx7i9kmipiyh6n5qd60m-virglrenderer-0.7.0
```
