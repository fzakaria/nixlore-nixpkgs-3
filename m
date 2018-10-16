From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imapfilter: 2.6.11 -> 2.6.12
Date: Tue, 16 Oct 2018 04:13:40 +0000
Message-ID: <48504.c430094866@nixpkgs.nixlore.dev>
In-Reply-To: <48504@nixpkgs.nixlore.dev>
References: <48504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48504#issuecomment-430094866
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48504&attempt_id=fc783d29-d3a5-471f-92dc-71f52409c35e)

Attempted: imapfilter

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/aq0mrn5w2pwbmwawvl0ma1zljkkjfln6-imapfilter-2.6.12/man to /nix/store/aq0mrn5w2pwbmwawvl0ma1zljkkjfln6-imapfilter-2.6.12/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/aq0mrn5w2pwbmwawvl0ma1zljkkjfln6-imapfilter-2.6.12
shrinking /nix/store/aq0mrn5w2pwbmwawvl0ma1zljkkjfln6-imapfilter-2.6.12/bin/imapfilter
gzipping man pages under /nix/store/aq0mrn5w2pwbmwawvl0ma1zljkkjfln6-imapfilter-2.6.12/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/aq0mrn5w2pwbmwawvl0ma1zljkkjfln6-imapfilter-2.6.12/bin
patching script interpreter paths in /nix/store/aq0mrn5w2pwbmwawvl0ma1zljkkjfln6-imapfilter-2.6.12
checking for references to /build in /nix/store/aq0mrn5w2pwbmwawvl0ma1zljkkjfln6-imapfilter-2.6.12...
/nix/store/aq0mrn5w2pwbmwawvl0ma1zljkkjfln6-imapfilter-2.6.12
```
