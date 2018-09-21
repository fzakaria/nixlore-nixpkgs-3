From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: 2018.09.10 -> 2018.09.18
Date: Fri, 21 Sep 2018 20:50:13 +0000
Message-ID: <47151.c423666660@nixpkgs.nixlore.dev>
In-Reply-To: <47151@nixpkgs.nixlore.dev>
References: <47151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47151#issuecomment-423666660
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47151&attempt_id=dfdad347-92e9-47b5-baef-bdbe3d1983b6)

Attempted: youtube-dl

Partial log (click to expand)
```
/build/youtube-dl
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jlmv1xiq9pap5y6q4i53gck1c6aynvbz-python3.6-youtube-dl-2018.09.18
gzipping man pages under /nix/store/jlmv1xiq9pap5y6q4i53gck1c6aynvbz-python3.6-youtube-dl-2018.09.18/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jlmv1xiq9pap5y6q4i53gck1c6aynvbz-python3.6-youtube-dl-2018.09.18/lib  /nix/store/jlmv1xiq9pap5y6q4i53gck1c6aynvbz-python3.6-youtube-dl-2018.09.18/bin
patching script interpreter paths in /nix/store/jlmv1xiq9pap5y6q4i53gck1c6aynvbz-python3.6-youtube-dl-2018.09.18
checking for references to /build in /nix/store/jlmv1xiq9pap5y6q4i53gck1c6aynvbz-python3.6-youtube-dl-2018.09.18...
wrapping `/nix/store/jlmv1xiq9pap5y6q4i53gck1c6aynvbz-python3.6-youtube-dl-2018.09.18/bin/youtube-dl'...
/nix/store/jlmv1xiq9pap5y6q4i53gck1c6aynvbz-python3.6-youtube-dl-2018.09.18
```
