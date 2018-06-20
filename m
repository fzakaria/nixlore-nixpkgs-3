From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shotcut: 18.06.02 -> 18.05.08
Date: Wed, 20 Jun 2018 12:36:07 +0000
Message-ID: <42300.c398733250@nixpkgs.nixlore.dev>
In-Reply-To: <42300@nixpkgs.nixlore.dev>
References: <42300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42300#issuecomment-398733250
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42300&attempt_id=1f55cf0c-99c6-40ac-9404-026d80c1f440)

Attempted: shotcut

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pf1asi255gk3g2i8yp947nyji2ma6bd1-shotcut-18.06.02
shrinking /nix/store/pf1asi255gk3g2i8yp947nyji2ma6bd1-shotcut-18.06.02/bin/.shotcut-wrapped
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pf1asi255gk3g2i8yp947nyji2ma6bd1-shotcut-18.06.02/bin
patching script interpreter paths in /nix/store/pf1asi255gk3g2i8yp947nyji2ma6bd1-shotcut-18.06.02
checking for references to /build in /nix/store/pf1asi255gk3g2i8yp947nyji2ma6bd1-shotcut-18.06.02...
postPatchMkspecs
postPatchMkspecs
/nix/store/pf1asi255gk3g2i8yp947nyji2ma6bd1-shotcut-18.06.02
```
