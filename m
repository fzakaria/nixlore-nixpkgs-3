From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Make "localizations" sane again
Date: Fri, 23 Mar 2018 02:02:26 +0000
Message-ID: <37012.c375515814@nixpkgs.nixlore.dev>
In-Reply-To: <37012@nixpkgs.nixlore.dev>
References: <37012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37012#issuecomment-375515814
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37012&attempt_id=74f1f1f8-8dfd-408c-ad7d-9f839e254f1d)

Attempted: girara, irssi, harfbuzz

Partial log (click to expand)
```
strip is /nix/store/ry8fzbr5myz674sif6804xvw7555m7jd-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ym6612gl1za5lx3ppgc72rp235gbm9jf-gdk-pixbuf-2.36.11-man
checking for references to /build in /nix/store/ym6612gl1za5lx3ppgc72rp235gbm9jf-gdk-pixbuf-2.36.11-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/vzfn3g8fix8f2lcpq1ryvd6lihqmdwx1-gdk-pixbuf-2.36.11-devdoc
strip is /nix/store/ry8fzbr5myz674sif6804xvw7555m7jd-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/vzfn3g8fix8f2lcpq1ryvd6lihqmdwx1-gdk-pixbuf-2.36.11-devdoc
checking for references to /build in /nix/store/vzfn3g8fix8f2lcpq1ryvd6lihqmdwx1-gdk-pixbuf-2.36.11-devdoc...
cannot build derivation '/nix/store/7b0g54dj47ii0c51krcdbrb0jgkcgckz-gtk+3-3.22.29.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/aazbsi98jwqajq2cxfiss1m5vzghn82k-girara-0.2.8.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/aazbsi98jwqajq2cxfiss1m5vzghn82k-girara-0.2.8.drv' failed
```
