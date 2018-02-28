From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_spidermonkey=5F52:_52.2.1gnome1_=E2=86=92_52.6.?= =?utf-8?q?0?=
Date: Wed, 28 Feb 2018 12:55:54 +0000
Message-ID: <35592.c369230889@nixpkgs.nixlore.dev>
In-Reply-To: <35592@nixpkgs.nixlore.dev>
References: <35592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35592#issuecomment-369230889
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35592&attempt_id=ebc72bfb-ac46-4b36-8481-bad7a4fc1667)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vmk2hgm687yx24jwacbr843r32gg5sic-spidermonkey-52.6.0
shrinking /nix/store/vmk2hgm687yx24jwacbr843r32gg5sic-spidermonkey-52.6.0/bin/js52
shrinking /nix/store/vmk2hgm687yx24jwacbr843r32gg5sic-spidermonkey-52.6.0/lib/libmozjs-52.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vmk2hgm687yx24jwacbr843r32gg5sic-spidermonkey-52.6.0/lib  /nix/store/vmk2hgm687yx24jwacbr843r32gg5sic-spidermonkey-52.6.0/bin 
patching script interpreter paths in /nix/store/vmk2hgm687yx24jwacbr843r32gg5sic-spidermonkey-52.6.0
/nix/store/vmk2hgm687yx24jwacbr843r32gg5sic-spidermonkey-52.6.0/bin/js52-config: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-spidermonkey-52.6.0.drv-0 in /nix/store/vmk2hgm687yx24jwacbr843r32gg5sic-spidermonkey-52.6.0...
/nix/store/vmk2hgm687yx24jwacbr843r32gg5sic-spidermonkey-52.6.0
```
