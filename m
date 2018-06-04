From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.vinagre: fix build
Date: Mon, 04 Jun 2018 14:39:37 +0000
Message-ID: <41449.c394378481@nixpkgs.nixlore.dev>
In-Reply-To: <41449@nixpkgs.nixlore.dev>
References: <41449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41449#issuecomment-394378481
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41449&attempt_id=c0768d41-6431-4ad2-9e43-05ef845b08fe)

Attempted: gnome3.vinagre

Partial log (click to expand)
```
glibPreFixupPhase
hicolorPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yjs836mp5wlccd4smv1grqh6wfh8jqms-vinagre-3.22.0
shrinking /nix/store/yjs836mp5wlccd4smv1grqh6wfh8jqms-vinagre-3.22.0/bin/.vinagre-wrapped
gzipping man pages under /nix/store/yjs836mp5wlccd4smv1grqh6wfh8jqms-vinagre-3.22.0/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yjs836mp5wlccd4smv1grqh6wfh8jqms-vinagre-3.22.0/bin
patching script interpreter paths in /nix/store/yjs836mp5wlccd4smv1grqh6wfh8jqms-vinagre-3.22.0
checking for references to /build in /nix/store/yjs836mp5wlccd4smv1grqh6wfh8jqms-vinagre-3.22.0...
```
