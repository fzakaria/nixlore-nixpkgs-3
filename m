From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sxiv: 1.3.2 -> 24
Date: Sat, 24 Feb 2018 10:37:24 +0000
Message-ID: <35459.c368218943@nixpkgs.nixlore.dev>
In-Reply-To: <35459@nixpkgs.nixlore.dev>
References: <35459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35459#issuecomment-368218943
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35459&attempt_id=7e4c99ff-423f-491a-8ad1-7b9fe58696d2)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/39ynr6zcywkbmhxcvxdsvkj95380f7f6-sxiv-24
shrinking /nix/store/39ynr6zcywkbmhxcvxdsvkj95380f7f6-sxiv-24/bin/sxiv
gzipping man pages under /nix/store/39ynr6zcywkbmhxcvxdsvkj95380f7f6-sxiv-24/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/39ynr6zcywkbmhxcvxdsvkj95380f7f6-sxiv-24/bin 
patching script interpreter paths in /nix/store/39ynr6zcywkbmhxcvxdsvkj95380f7f6-sxiv-24
/nix/store/39ynr6zcywkbmhxcvxdsvkj95380f7f6-sxiv-24/share/sxiv/exec/image-info: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/39ynr6zcywkbmhxcvxdsvkj95380f7f6-sxiv-24/share/sxiv/exec/key-handler: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-sxiv-24.drv-0 in /nix/store/39ynr6zcywkbmhxcvxdsvkj95380f7f6-sxiv-24...
/nix/store/39ynr6zcywkbmhxcvxdsvkj95380f7f6-sxiv-24
```
