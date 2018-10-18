From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] znc: add option to enable unicode support
Date: Thu, 18 Oct 2018 20:02:20 +0000
Message-ID: <48678.c431143019@nixpkgs.nixlore.dev>
In-Reply-To: <48678@nixpkgs.nixlore.dev>
References: <48678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48678#issuecomment-431143019
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48678&attempt_id=c162f05d-1076-47c8-ba02-14633ace89d4)

Attempted: znc

Partial log (click to expand)
```
shrinking /nix/store/j06ikb104dccsg8ik27yw64vix16af00-znc-1.7.1/lib/znc/adminlog.so
shrinking /nix/store/j06ikb104dccsg8ik27yw64vix16af00-znc-1.7.1/lib/znc/admindebug.so
shrinking /nix/store/j06ikb104dccsg8ik27yw64vix16af00-znc-1.7.1/bin/znc
gzipping man pages under /nix/store/j06ikb104dccsg8ik27yw64vix16af00-znc-1.7.1/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j06ikb104dccsg8ik27yw64vix16af00-znc-1.7.1/lib  /nix/store/j06ikb104dccsg8ik27yw64vix16af00-znc-1.7.1/bin
patching script interpreter paths in /nix/store/j06ikb104dccsg8ik27yw64vix16af00-znc-1.7.1
/nix/store/j06ikb104dccsg8ik27yw64vix16af00-znc-1.7.1/bin/znc-buildmod: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/j06ikb104dccsg8ik27yw64vix16af00-znc-1.7.1...
/nix/store/j06ikb104dccsg8ik27yw64vix16af00-znc-1.7.1
```
