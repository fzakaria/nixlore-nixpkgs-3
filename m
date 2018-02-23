From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winetricks: 20171222 -> 20180217
Date: Fri, 23 Feb 2018 08:08:23 +0000
Message-ID: <35384.c367938618@nixpkgs.nixlore.dev>
In-Reply-To: <35384@nixpkgs.nixlore.dev>
References: <35384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35384#issuecomment-367938618
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35384&attempt_id=0fd5865c-ae8e-45bd-8edb-0a0b258decfc)

Partial log (click to expand)
```
install -m 644 src/winetricks.svg /nix/store/zrgfcl2hmv23kcd0b8qzfcq7dl2lwgvy-winetricks-20180217/share/icons/hicolor/scalable/apps/winetricks.svg
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zrgfcl2hmv23kcd0b8qzfcq7dl2lwgvy-winetricks-20180217
gzipping man pages under /nix/store/zrgfcl2hmv23kcd0b8qzfcq7dl2lwgvy-winetricks-20180217/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zrgfcl2hmv23kcd0b8qzfcq7dl2lwgvy-winetricks-20180217/bin 
patching script interpreter paths in /nix/store/zrgfcl2hmv23kcd0b8qzfcq7dl2lwgvy-winetricks-20180217
/nix/store/zrgfcl2hmv23kcd0b8qzfcq7dl2lwgvy-winetricks-20180217/bin/winetricks: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-winetricks-20180217.drv-0 in /nix/store/zrgfcl2hmv23kcd0b8qzfcq7dl2lwgvy-winetricks-20180217...
/nix/store/zrgfcl2hmv23kcd0b8qzfcq7dl2lwgvy-winetricks-20180217
```
