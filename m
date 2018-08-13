From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xsecurelock: git-2018-07-10 -> 1.0
Date: Mon, 13 Aug 2018 23:03:01 +0000
Message-ID: <44998.c412694718@nixpkgs.nixlore.dev>
In-Reply-To: <44998@nixpkgs.nixlore.dev>
References: <44998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44998#issuecomment-412694718
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44998&attempt_id=b58f88ea-47d4-40b5-8972-0b8d5cf6c33c)

Attempted: xsecurelock

Partial log (click to expand)
```
shrinking /nix/store/3967crb4g6shmyzn782ynpdqwdb36sr8-xsecurelock-1.0/bin/xsecurelock
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3967crb4g6shmyzn782ynpdqwdb36sr8-xsecurelock-1.0/libexec  /nix/store/3967crb4g6shmyzn782ynpdqwdb36sr8-xsecurelock-1.0/bin
patching script interpreter paths in /nix/store/3967crb4g6shmyzn782ynpdqwdb36sr8-xsecurelock-1.0
/nix/store/3967crb4g6shmyzn782ynpdqwdb36sr8-xsecurelock-1.0/libexec/xsecurelock/saver_xscreensaver: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
/nix/store/3967crb4g6shmyzn782ynpdqwdb36sr8-xsecurelock-1.0/libexec/xsecurelock/auth_pamtester: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
/nix/store/3967crb4g6shmyzn782ynpdqwdb36sr8-xsecurelock-1.0/libexec/xsecurelock/auth_htpasswd: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
/nix/store/3967crb4g6shmyzn782ynpdqwdb36sr8-xsecurelock-1.0/libexec/xsecurelock/saver_blank: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/3967crb4g6shmyzn782ynpdqwdb36sr8-xsecurelock-1.0...
/nix/store/3967crb4g6shmyzn782ynpdqwdb36sr8-xsecurelock-1.0
```
