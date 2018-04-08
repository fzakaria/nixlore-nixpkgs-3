From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sigal: add ffmpeg to PATH
Date: Sun, 08 Apr 2018 14:50:36 +0000
Message-ID: <38614.c379556195@nixpkgs.nixlore.dev>
In-Reply-To: <38614@nixpkgs.nixlore.dev>
References: <38614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38614#issuecomment-379556195
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38614&attempt_id=6b376751-1550-43b0-9a1a-4e4096686eda)

Attempted: sigal

Partial log (click to expand)
```
Successfully installed sigal-1.4.0
/build/sigal-1.4.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6wi5y2fpihhsfb6wh2yypz2h44515pgj-sigal-1.4.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6wi5y2fpihhsfb6wh2yypz2h44515pgj-sigal-1.4.0/lib  /nix/store/6wi5y2fpihhsfb6wh2yypz2h44515pgj-sigal-1.4.0/bin
patching script interpreter paths in /nix/store/6wi5y2fpihhsfb6wh2yypz2h44515pgj-sigal-1.4.0
checking for references to /build in /nix/store/6wi5y2fpihhsfb6wh2yypz2h44515pgj-sigal-1.4.0...
wrapping `/nix/store/6wi5y2fpihhsfb6wh2yypz2h44515pgj-sigal-1.4.0/bin/sigal'...
/nix/store/6wi5y2fpihhsfb6wh2yypz2h44515pgj-sigal-1.4.0
```
