From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] apvlv: add .desktop file
Date: Mon, 15 Oct 2018 10:12:22 +0000
Message-ID: <48095.c429787988@nixpkgs.nixlore.dev>
In-Reply-To: <48095@nixpkgs.nixlore.dev>
References: <48095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48095#issuecomment-429787988
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48095&attempt_id=d114d9f0-22a5-4c76-aa3f-ba14a8e39edb)

Attempted: apvlv

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/2hdn06zmijllmhnr1br13slb1kczl2yp-apvlv-0.1.5/bin/apvlv
shrinking RPATHs of ELF executables and libraries in /nix/store/2hdn06zmijllmhnr1br13slb1kczl2yp-apvlv-0.1.5
shrinking /nix/store/2hdn06zmijllmhnr1br13slb1kczl2yp-apvlv-0.1.5/bin/.apvlv-wrapped
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2hdn06zmijllmhnr1br13slb1kczl2yp-apvlv-0.1.5/bin
patching script interpreter paths in /nix/store/2hdn06zmijllmhnr1br13slb1kczl2yp-apvlv-0.1.5
checking for references to /build in /nix/store/2hdn06zmijllmhnr1br13slb1kczl2yp-apvlv-0.1.5...
/nix/store/2hdn06zmijllmhnr1br13slb1kczl2yp-apvlv-0.1.5
```
