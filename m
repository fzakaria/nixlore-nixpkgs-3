From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh_hpn: 7.5p1 -> 7.6p1
Date: Fri, 06 Apr 2018 22:46:02 +0000
Message-ID: <38534.c379404044@nixpkgs.nixlore.dev>
In-Reply-To: <38534@nixpkgs.nixlore.dev>
References: <38534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38534#issuecomment-379404044
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38534&attempt_id=2c6b2807-9cab-484f-8493-8cd1066180f3)

Attempted: openssh_hpn

Partial log (click to expand)
```
shrinking /nix/store/ysyg6046217p9xd4c0inaf1x16gqf1gi-openssh-7.6p1/libexec/ssh-keysign
shrinking /nix/store/ysyg6046217p9xd4c0inaf1x16gqf1gi-openssh-7.6p1/libexec/ssh-pkcs11-helper
shrinking /nix/store/ysyg6046217p9xd4c0inaf1x16gqf1gi-openssh-7.6p1/libexec/sftp-server
gzipping man pages under /nix/store/ysyg6046217p9xd4c0inaf1x16gqf1gi-openssh-7.6p1/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ysyg6046217p9xd4c0inaf1x16gqf1gi-openssh-7.6p1/libexec  /nix/store/ysyg6046217p9xd4c0inaf1x16gqf1gi-openssh-7.6p1/bin
patching script interpreter paths in /nix/store/ysyg6046217p9xd4c0inaf1x16gqf1gi-openssh-7.6p1
/nix/store/ysyg6046217p9xd4c0inaf1x16gqf1gi-openssh-7.6p1/bin/ssh-copy-id: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/ysyg6046217p9xd4c0inaf1x16gqf1gi-openssh-7.6p1...
/nix/store/ysyg6046217p9xd4c0inaf1x16gqf1gi-openssh-7.6p1
```
