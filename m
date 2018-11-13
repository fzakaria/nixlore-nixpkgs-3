From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-clipboard: init at 1.0.0
Date: Tue, 13 Nov 2018 15:10:57 +0000
Message-ID: <50314.c438300442@nixpkgs.nixlore.dev>
In-Reply-To: <50314@nixpkgs.nixlore.dev>
References: <50314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50314#issuecomment-438300442
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50314&attempt_id=a884b4a3-290b-4d84-8811-18eae80a7320)

Attempted: wl-clipboard

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fxblgn21pmar9hijv1x874vzv337qwzg-wl-clipboard-1.0.0
shrinking /nix/store/fxblgn21pmar9hijv1x874vzv337qwzg-wl-clipboard-1.0.0/bin/wl-paste
shrinking /nix/store/fxblgn21pmar9hijv1x874vzv337qwzg-wl-clipboard-1.0.0/bin/wl-copy
gzipping man pages under /nix/store/fxblgn21pmar9hijv1x874vzv337qwzg-wl-clipboard-1.0.0/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fxblgn21pmar9hijv1x874vzv337qwzg-wl-clipboard-1.0.0/bin
patching script interpreter paths in /nix/store/fxblgn21pmar9hijv1x874vzv337qwzg-wl-clipboard-1.0.0
checking for references to /build in /nix/store/fxblgn21pmar9hijv1x874vzv337qwzg-wl-clipboard-1.0.0...
/nix/store/fxblgn21pmar9hijv1x874vzv337qwzg-wl-clipboard-1.0.0
```
