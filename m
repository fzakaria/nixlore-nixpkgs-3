From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxSVG: 1.5.11 -> 1.5.13
Date: Sat, 10 Mar 2018 02:20:54 +0000
Message-ID: <36720.c371994915@nixpkgs.nixlore.dev>
In-Reply-To: <36720@nixpkgs.nixlore.dev>
References: <36720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36720#issuecomment-371994915
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36720&attempt_id=815afecf-c5e7-42cc-a776-1a95c590b8a4)

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lzhjgkhz6zk3fxa2ipw6r5j27ra1093a-wxSVG-1.5.13
shrinking /nix/store/lzhjgkhz6zk3fxa2ipw6r5j27ra1093a-wxSVG-1.5.13/bin/svgview
shrinking /nix/store/lzhjgkhz6zk3fxa2ipw6r5j27ra1093a-wxSVG-1.5.13/lib/libwxsvg.so.3.10.5
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/lzhjgkhz6zk3fxa2ipw6r5j27ra1093a-wxSVG-1.5.13/lib  /nix/store/lzhjgkhz6zk3fxa2ipw6r5j27ra1093a-wxSVG-1.5.13/bin
patching script interpreter paths in /nix/store/lzhjgkhz6zk3fxa2ipw6r5j27ra1093a-wxSVG-1.5.13
checking for references to /build in /nix/store/lzhjgkhz6zk3fxa2ipw6r5j27ra1093a-wxSVG-1.5.13...
/nix/store/lzhjgkhz6zk3fxa2ipw6r5j27ra1093a-wxSVG-1.5.13
```
