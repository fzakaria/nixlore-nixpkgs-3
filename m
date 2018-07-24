From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmysofa: init at 0.6 and enable in ffmpeg-full
Date: Tue, 24 Jul 2018 21:51:03 +0000
Message-ID: <43641.c407563810@nixpkgs.nixlore.dev>
In-Reply-To: <43641@nixpkgs.nixlore.dev>
References: <43641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43641#issuecomment-407563810
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43641&attempt_id=72432240-7ca2-42e1-bd61-f9554557afe9)

Attempted: mpv

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2yyw98rk6zplkgafq1dqsmhihzzyx0jw-mpv-0.29.0
shrinking /nix/store/2yyw98rk6zplkgafq1dqsmhihzzyx0jw-mpv-0.29.0/lib/libmpv.so.1.101.0
shrinking /nix/store/2yyw98rk6zplkgafq1dqsmhihzzyx0jw-mpv-0.29.0/bin/.mpv-wrapped
gzipping man pages under /nix/store/2yyw98rk6zplkgafq1dqsmhihzzyx0jw-mpv-0.29.0/share/man/
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2yyw98rk6zplkgafq1dqsmhihzzyx0jw-mpv-0.29.0/lib  /nix/store/2yyw98rk6zplkgafq1dqsmhihzzyx0jw-mpv-0.29.0/bin
patching script interpreter paths in /nix/store/2yyw98rk6zplkgafq1dqsmhihzzyx0jw-mpv-0.29.0
checking for references to /build in /nix/store/2yyw98rk6zplkgafq1dqsmhihzzyx0jw-mpv-0.29.0...
/nix/store/2yyw98rk6zplkgafq1dqsmhihzzyx0jw-mpv-0.29.0
```
