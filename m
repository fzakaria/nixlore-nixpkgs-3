From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gosmore: fix build with gcc7
Date: Tue, 27 Mar 2018 21:33:17 +0000
Message-ID: <37938.c376683040@nixpkgs.nixlore.dev>
In-Reply-To: <37938@nixpkgs.nixlore.dev>
References: <37938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37938#issuecomment-376683040
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37938&attempt_id=af080d7e-fef2-4c6e-bba7-6e094429e06f)

Attempted: gosmore

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mc5cjbz2y2gz1hfifcl5219dis73gq6y-gosmore-r31801
shrinking /nix/store/mc5cjbz2y2gz1hfifcl5219dis73gq6y-gosmore-r31801/bin/gosmore
gzipping man pages under /nix/store/mc5cjbz2y2gz1hfifcl5219dis73gq6y-gosmore-r31801/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/mc5cjbz2y2gz1hfifcl5219dis73gq6y-gosmore-r31801/bin
patching script interpreter paths in /nix/store/mc5cjbz2y2gz1hfifcl5219dis73gq6y-gosmore-r31801
checking for references to /build in /nix/store/mc5cjbz2y2gz1hfifcl5219dis73gq6y-gosmore-r31801...
/nix/store/mc5cjbz2y2gz1hfifcl5219dis73gq6y-gosmore-r31801
```
