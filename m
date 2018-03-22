From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvpx: 1.6.1 -> 1.7.0
Date: Thu, 22 Mar 2018 23:33:38 +0000
Message-ID: <37668.c375491631@nixpkgs.nixlore.dev>
In-Reply-To: <37668@nixpkgs.nixlore.dev>
References: <37668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37668#issuecomment-375491631
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37668&attempt_id=b5d344c6-4dc3-4c2d-9075-a51225a0d61e)

Attempted: libvpx

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/y6dr12i6nnma63anrl6mni0754apfg8s-libvpx-1.7.0-dev/lib
patching script interpreter paths in /nix/store/y6dr12i6nnma63anrl6mni0754apfg8s-libvpx-1.7.0-dev
checking for references to /build in /nix/store/y6dr12i6nnma63anrl6mni0754apfg8s-libvpx-1.7.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/94n8vzd1i3cgpx2lqb43m6570w3pskyq-libvpx-1.7.0
shrinking /nix/store/94n8vzd1i3cgpx2lqb43m6570w3pskyq-libvpx-1.7.0/lib/libvpx.so.5.0.0
strip is /nix/store/fzawmqln44kzgaf4x36h1wycfsamgnnl-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/94n8vzd1i3cgpx2lqb43m6570w3pskyq-libvpx-1.7.0/lib
patching script interpreter paths in /nix/store/94n8vzd1i3cgpx2lqb43m6570w3pskyq-libvpx-1.7.0
checking for references to /build in /nix/store/94n8vzd1i3cgpx2lqb43m6570w3pskyq-libvpx-1.7.0...
/nix/store/gkhw0qcq56rsbh9bq08mlnj54qmxr563-libvpx-1.7.0-bin
```
