From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsaOss: 1.0.28 -> 1.1.6
Date: Wed, 11 Apr 2018 10:15:03 +0000
Message-ID: <38749.c380401519@nixpkgs.nixlore.dev>
In-Reply-To: <38749@nixpkgs.nixlore.dev>
References: <38749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38749#issuecomment-380401519
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38749&attempt_id=1b62dee1-05bc-4cb8-9815-ca2c3948944e)

Attempted: alsaOss

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/x4l70759q1c4gjq4h8prws3swww92z81-alsa-oss-1.1.6
shrinking /nix/store/x4l70759q1c4gjq4h8prws3swww92z81-alsa-oss-1.1.6/lib/libaoss.so.0.0.0
/nix/store/x4l70759q1c4gjq4h8prws3swww92z81-alsa-oss-1.1.6
shrinking /nix/store/x4l70759q1c4gjq4h8prws3swww92z81-alsa-oss-1.1.6/lib/libalsatoss.so.0.0.0
gzipping man pages under /nix/store/x4l70759q1c4gjq4h8prws3swww92z81-alsa-oss-1.1.6/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/x4l70759q1c4gjq4h8prws3swww92z81-alsa-oss-1.1.6/lib  /nix/store/x4l70759q1c4gjq4h8prws3swww92z81-alsa-oss-1.1.6/bin
patching script interpreter paths in /nix/store/x4l70759q1c4gjq4h8prws3swww92z81-alsa-oss-1.1.6
/nix/store/x4l70759q1c4gjq4h8prws3swww92z81-alsa-oss-1.1.6/bin/aoss: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /tmp/nix-build-alsa-oss-1.1.6.drv-0 in /nix/store/x4l70759q1c4gjq4h8prws3swww92z81-alsa-oss-1.1.6...
```
