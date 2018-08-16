From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xscreensaver: 5.39 -> 5.40
Date: Thu, 16 Aug 2018 18:49:56 +0000
Message-ID: <45128.c413647852@nixpkgs.nixlore.dev>
In-Reply-To: <45128@nixpkgs.nixlore.dev>
References: <45128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45128#issuecomment-413647852
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45128&attempt_id=cdaf633c-e39d-4736-901b-19899dfbd674)

Attempted: xscreensaver

Partial log (click to expand)
```
shrinking /nix/store/hj2p1rsqx18rdw41gnxr46zn8zccrk5x-xscreensaver-5.40/libexec/xscreensaver/bouboule
shrinking /nix/store/hj2p1rsqx18rdw41gnxr46zn8zccrk5x-xscreensaver-5.40/libexec/xscreensaver/blitspin
shrinking /nix/store/hj2p1rsqx18rdw41gnxr46zn8zccrk5x-xscreensaver-5.40/libexec/xscreensaver/attraction
gzipping man pages under /nix/store/hj2p1rsqx18rdw41gnxr46zn8zccrk5x-xscreensaver-5.40/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hj2p1rsqx18rdw41gnxr46zn8zccrk5x-xscreensaver-5.40/libexec  /nix/store/hj2p1rsqx18rdw41gnxr46zn8zccrk5x-xscreensaver-5.40/bin
patching script interpreter paths in /nix/store/hj2p1rsqx18rdw41gnxr46zn8zccrk5x-xscreensaver-5.40
/nix/store/hj2p1rsqx18rdw41gnxr46zn8zccrk5x-xscreensaver-5.40/libexec/xscreensaver/ljlatest: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/hj2p1rsqx18rdw41gnxr46zn8zccrk5x-xscreensaver-5.40...
/nix/store/hj2p1rsqx18rdw41gnxr46zn8zccrk5x-xscreensaver-5.40
```
