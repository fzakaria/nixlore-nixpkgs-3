From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: 2.2.8 -> 2.2.9
Date: Thu, 02 Aug 2018 19:19:43 +0000
Message-ID: <43431.c410038508@nixpkgs.nixlore.dev>
In-Reply-To: <43431@nixpkgs.nixlore.dev>
References: <43431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43431#issuecomment-410038508
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43431&attempt_id=6ec5829a-438d-4039-b1ce-8cd223dc404e)

Attempted: gnupg

Partial log (click to expand)
```
shrinking /nix/store/plyppnd1gr5gysakd8pxdc3nffqy72yh-gnupg-2.2.9/bin/kbxutil
gzipping man pages under /nix/store/plyppnd1gr5gysakd8pxdc3nffqy72yh-gnupg-2.2.9/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/plyppnd1gr5gysakd8pxdc3nffqy72yh-gnupg-2.2.9/lib  /nix/store/plyppnd1gr5gysakd8pxdc3nffqy72yh-gnupg-2.2.9/libexec  /nix/store/plyppnd1gr5gysakd8pxdc3nffqy72yh-gnupg-2.2.9/bin  /nix/store/plyppnd1gr5gysakd8pxdc3nffqy72yh-gnupg-2.2.9/sbin
patching script interpreter paths in /nix/store/plyppnd1gr5gysakd8pxdc3nffqy72yh-gnupg-2.2.9
/nix/store/plyppnd1gr5gysakd8pxdc3nffqy72yh-gnupg-2.2.9/sbin/applygnupgdefaults: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
/nix/store/plyppnd1gr5gysakd8pxdc3nffqy72yh-gnupg-2.2.9/sbin/addgnupghome: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/plyppnd1gr5gysakd8pxdc3nffqy72yh-gnupg-2.2.9...
moving /nix/store/plyppnd1gr5gysakd8pxdc3nffqy72yh-gnupg-2.2.9/sbin/* to /nix/store/plyppnd1gr5gysakd8pxdc3nffqy72yh-gnupg-2.2.9/bin
/nix/store/plyppnd1gr5gysakd8pxdc3nffqy72yh-gnupg-2.2.9
```
