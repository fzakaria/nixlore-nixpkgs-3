From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpg123: 1.25.8 -> 1.25.10
Date: Tue, 03 Apr 2018 19:36:23 +0000
Message-ID: <38403.c378370262@nixpkgs.nixlore.dev>
In-Reply-To: <38403@nixpkgs.nixlore.dev>
References: <38403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38403#issuecomment-378370262
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38403&attempt_id=d014941c-da34-4db8-9621-f9731c5e28bf)

Attempted: mpg123

Partial log (click to expand)
```
shrinking /nix/store/f6dj563kl9y6bjmh8bzpx67dpg7nqwkr-mpg123-1.25.10/lib/mpg123/output_alsa.so
shrinking /nix/store/f6dj563kl9y6bjmh8bzpx67dpg7nqwkr-mpg123-1.25.10/lib/mpg123/output_oss.so
shrinking /nix/store/f6dj563kl9y6bjmh8bzpx67dpg7nqwkr-mpg123-1.25.10/lib/mpg123/output_dummy.so
shrinking /nix/store/f6dj563kl9y6bjmh8bzpx67dpg7nqwkr-mpg123-1.25.10/lib/libout123.so.0.2.2
gzipping man pages under /nix/store/f6dj563kl9y6bjmh8bzpx67dpg7nqwkr-mpg123-1.25.10/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/f6dj563kl9y6bjmh8bzpx67dpg7nqwkr-mpg123-1.25.10/lib  /nix/store/f6dj563kl9y6bjmh8bzpx67dpg7nqwkr-mpg123-1.25.10/bin
patching script interpreter paths in /nix/store/f6dj563kl9y6bjmh8bzpx67dpg7nqwkr-mpg123-1.25.10
checking for references to /tmp/nix-build-mpg123-1.25.10.drv-0 in /nix/store/f6dj563kl9y6bjmh8bzpx67dpg7nqwkr-mpg123-1.25.10...
/nix/store/f6dj563kl9y6bjmh8bzpx67dpg7nqwkr-mpg123-1.25.10
```
