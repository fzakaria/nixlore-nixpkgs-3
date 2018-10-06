From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abcde: 2.8.1 -> 2.9.2
Date: Sat, 06 Oct 2018 09:28:19 +0000
Message-ID: <47958.c427559684@nixpkgs.nixlore.dev>
In-Reply-To: <47958@nixpkgs.nixlore.dev>
References: <47958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47958#issuecomment-427559684
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47958&attempt_id=d6d98821-2c0a-4820-9e9c-c109e6d9244a)

Attempted: abcde

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/dj13hnn9xh9sahh04jcsfshv0y84nkgj-abcde-2.9.2
gzipping man pages under /nix/store/dj13hnn9xh9sahh04jcsfshv0y84nkgj-abcde-2.9.2/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dj13hnn9xh9sahh04jcsfshv0y84nkgj-abcde-2.9.2/bin
patching script interpreter paths in /nix/store/dj13hnn9xh9sahh04jcsfshv0y84nkgj-abcde-2.9.2
/nix/store/dj13hnn9xh9sahh04jcsfshv0y84nkgj-abcde-2.9.2/bin/abcde-musicbrainz-tool: interpreter directive changed from "/usr/bin/perl" to "/nix/store/qadiwdmbvnrkfynqh4qc1204mc0cjd2a-perl-5.28.0/bin/perl"
/nix/store/dj13hnn9xh9sahh04jcsfshv0y84nkgj-abcde-2.9.2/bin/cddb-tool: interpreter directive changed from "/bin/bash" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/bash"
/nix/store/dj13hnn9xh9sahh04jcsfshv0y84nkgj-abcde-2.9.2/bin/abcde: interpreter directive changed from "/bin/bash" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/dj13hnn9xh9sahh04jcsfshv0y84nkgj-abcde-2.9.2...
/nix/store/dj13hnn9xh9sahh04jcsfshv0y84nkgj-abcde-2.9.2
```
