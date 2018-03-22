From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: 1.39 -> 1.40
Date: Thu, 22 Mar 2018 09:13:16 +0000
Message-ID: <37601.c375227752@nixpkgs.nixlore.dev>
In-Reply-To: <37601@nixpkgs.nixlore.dev>
References: <37601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37601#issuecomment-375227752
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37601&attempt_id=045d1ec7-3cf6-4309-804a-2339cd4ed306)

Attempted: rclone

Partial log (click to expand)
```
/nix/store/sjhl69fi9373rwbbf8klqy2k1sl4q4ig-rclone-1.40/share/go/src/github.com/ncw/rclone/vendor/github.com/ncw/swift/travis_realserver.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/sjhl69fi9373rwbbf8klqy2k1sl4q4ig-rclone-1.40/share/go/src/github.com/ncw/rclone/vendor/github.com/golang/protobuf/ptypes/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash -e"
/nix/store/sjhl69fi9373rwbbf8klqy2k1sl4q4ig-rclone-1.40/share/go/src/github.com/ncw/rclone/vendor/bazil.org/fuse/syscallx/generate: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/sjhl69fi9373rwbbf8klqy2k1sl4q4ig-rclone-1.40...
shrinking RPATHs of ELF executables and libraries in /nix/store/jq5qnm8gy0k4y0gv8sr4sqwn6zblc255-rclone-1.40-man
gzipping man pages under /nix/store/jq5qnm8gy0k4y0gv8sr4sqwn6zblc255-rclone-1.40-man/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/jq5qnm8gy0k4y0gv8sr4sqwn6zblc255-rclone-1.40-man
checking for references to /build in /nix/store/jq5qnm8gy0k4y0gv8sr4sqwn6zblc255-rclone-1.40-man...
/nix/store/45a558f63dyg3mj9l4273kpqad95ciq7-rclone-1.40-bin
```
