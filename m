From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite-web: init at 0.3.5
Date: Fri, 23 Nov 2018 15:06:59 +0000
Message-ID: <50955.c441263464@nixpkgs.nixlore.dev>
In-Reply-To: <50955@nixpkgs.nixlore.dev>
References: <50955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50955#issuecomment-441263464
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50955&attempt_id=ba005940-ad8c-432a-a04e-d15bcdab4d61)

Attempted: sqlite-web

Partial log (click to expand)
```
Successfully installed sqlite-web-0.3.5
/build/sqlite-web-0.3.5
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l9s2kjxyfj0srn1d1fs684j0mkjikbhj-sqlite-web-0.3.5
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l9s2kjxyfj0srn1d1fs684j0mkjikbhj-sqlite-web-0.3.5/lib  /nix/store/l9s2kjxyfj0srn1d1fs684j0mkjikbhj-sqlite-web-0.3.5/bin
patching script interpreter paths in /nix/store/l9s2kjxyfj0srn1d1fs684j0mkjikbhj-sqlite-web-0.3.5
checking for references to /build in /nix/store/l9s2kjxyfj0srn1d1fs684j0mkjikbhj-sqlite-web-0.3.5...
wrapping `/nix/store/l9s2kjxyfj0srn1d1fs684j0mkjikbhj-sqlite-web-0.3.5/bin/sqlite_web'...
/nix/store/l9s2kjxyfj0srn1d1fs684j0mkjikbhj-sqlite-web-0.3.5
```
