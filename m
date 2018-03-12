From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wxhexeditor: 0.22 -> 0.24
Date: Mon, 12 Mar 2018 21:41:30 +0000
Message-ID: <36832.c372472398@nixpkgs.nixlore.dev>
In-Reply-To: <36832@nixpkgs.nixlore.dev>
References: <36832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36832#issuecomment-372472398
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36832&attempt_id=e35a41cb-774c-4152-ba4f-0f0632cf1121)

Attempted: wxhexeditor

Partial log (click to expand)
```
install -D -m 644 locale/tr/wxHexEditor.mo //nix/store/wd4cdmgyyjcpj30y5vnl71nl9h05xkm8-wxHexEditor-v0.24/share/locale/tr/LC_MESSAGES/wxHexEditor.mo
install -D -m 644 locale/zh_CN/wxHexEditor.mo //nix/store/wd4cdmgyyjcpj30y5vnl71nl9h05xkm8-wxHexEditor-v0.24/share/locale/zh_CN/LC_MESSAGES/wxHexEditor.mo
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wd4cdmgyyjcpj30y5vnl71nl9h05xkm8-wxHexEditor-v0.24
shrinking /nix/store/wd4cdmgyyjcpj30y5vnl71nl9h05xkm8-wxHexEditor-v0.24/bin/wxHexEditor
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wd4cdmgyyjcpj30y5vnl71nl9h05xkm8-wxHexEditor-v0.24/bin
patching script interpreter paths in /nix/store/wd4cdmgyyjcpj30y5vnl71nl9h05xkm8-wxHexEditor-v0.24
checking for references to /build in /nix/store/wd4cdmgyyjcpj30y5vnl71nl9h05xkm8-wxHexEditor-v0.24...
/nix/store/wd4cdmgyyjcpj30y5vnl71nl9h05xkm8-wxHexEditor-v0.24
```
