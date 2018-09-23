From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tig: fix zsh completion
Date: Sun, 23 Sep 2018 17:59:33 +0000
Message-ID: <47234.c423835000@nixpkgs.nixlore.dev>
In-Reply-To: <47234@nixpkgs.nixlore.dev>
References: <47234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47234#issuecomment-423835000
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47234&attempt_id=e46902c5-f543-4979-ade9-fff8497c72f7)

Attempted: tig

Partial log (click to expand)
```
rm doc/tigmanual.7.xml doc/tig.1.xml doc/tigrc.5.xml
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4sdv4nxbsi70hvfxiwgks7s4mdviyrqn-tig-2.4.1
shrinking /nix/store/4sdv4nxbsi70hvfxiwgks7s4mdviyrqn-tig-2.4.1/bin/.tig-wrapped
gzipping man pages under /nix/store/4sdv4nxbsi70hvfxiwgks7s4mdviyrqn-tig-2.4.1/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4sdv4nxbsi70hvfxiwgks7s4mdviyrqn-tig-2.4.1/bin
patching script interpreter paths in /nix/store/4sdv4nxbsi70hvfxiwgks7s4mdviyrqn-tig-2.4.1
checking for references to /build in /nix/store/4sdv4nxbsi70hvfxiwgks7s4mdviyrqn-tig-2.4.1...
/nix/store/4sdv4nxbsi70hvfxiwgks7s4mdviyrqn-tig-2.4.1
```
