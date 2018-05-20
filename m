From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: use toPythonApplication
Date: Sun, 20 May 2018 19:06:38 +0000
Message-ID: <40831.c390503927@nixpkgs.nixlore.dev>
In-Reply-To: <40831@nixpkgs.nixlore.dev>
References: <40831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40831#issuecomment-390503927
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40831&attempt_id=e7457f40-3789-4475-a458-a0d0a5c7f390)

Attempted: youtube-dl

Partial log (click to expand)
```
Successfully installed youtube-dl-2018.5.9
/build/youtube-dl
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/brh44ixrib5w8p96mwx3cwz59ig4f9cs-python2.7-youtube-dl-2018.05.09
gzipping man pages under /nix/store/brh44ixrib5w8p96mwx3cwz59ig4f9cs-python2.7-youtube-dl-2018.05.09/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/brh44ixrib5w8p96mwx3cwz59ig4f9cs-python2.7-youtube-dl-2018.05.09/lib  /nix/store/brh44ixrib5w8p96mwx3cwz59ig4f9cs-python2.7-youtube-dl-2018.05.09/bin
patching script interpreter paths in /nix/store/brh44ixrib5w8p96mwx3cwz59ig4f9cs-python2.7-youtube-dl-2018.05.09
checking for references to /build in /nix/store/brh44ixrib5w8p96mwx3cwz59ig4f9cs-python2.7-youtube-dl-2018.05.09...
wrapping `/nix/store/brh44ixrib5w8p96mwx3cwz59ig4f9cs-python2.7-youtube-dl-2018.05.09/bin/youtube-dl'...
```
