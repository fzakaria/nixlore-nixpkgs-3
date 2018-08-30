From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm: 1.26.0 -> 1.28.0
Date: Thu, 30 Aug 2018 21:54:26 +0000
Message-ID: <45817.c417479491@nixpkgs.nixlore.dev>
In-Reply-To: <45817@nixpkgs.nixlore.dev>
References: <45817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45817#issuecomment-417479491
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45817&attempt_id=9f391481-509a-4cc5-8877-912649288c9b)

Attempted: lightdm

Partial log (click to expand)
```
shrinking /nix/store/gpalm2krsp0jwbxi5041w16wcn2mw8p7-lightdm-1.28.0/libexec/lightdm-guest-session
shrinking /nix/store/gpalm2krsp0jwbxi5041w16wcn2mw8p7-lightdm-1.28.0/bin/dm-tool
shrinking /nix/store/gpalm2krsp0jwbxi5041w16wcn2mw8p7-lightdm-1.28.0/lib/liblightdm-gobject-1.so.0.0.0
gzipping man pages under /nix/store/gpalm2krsp0jwbxi5041w16wcn2mw8p7-lightdm-1.28.0/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gpalm2krsp0jwbxi5041w16wcn2mw8p7-lightdm-1.28.0/lib  /nix/store/gpalm2krsp0jwbxi5041w16wcn2mw8p7-lightdm-1.28.0/libexec  /nix/store/gpalm2krsp0jwbxi5041w16wcn2mw8p7-lightdm-1.28.0/bin  /nix/store/gpalm2krsp0jwbxi5041w16wcn2mw8p7-lightdm-1.28.0/sbin
patching script interpreter paths in /nix/store/gpalm2krsp0jwbxi5041w16wcn2mw8p7-lightdm-1.28.0
checking for references to /build in /nix/store/gpalm2krsp0jwbxi5041w16wcn2mw8p7-lightdm-1.28.0...
moving /nix/store/gpalm2krsp0jwbxi5041w16wcn2mw8p7-lightdm-1.28.0/sbin/* to /nix/store/gpalm2krsp0jwbxi5041w16wcn2mw8p7-lightdm-1.28.0/bin
/nix/store/gpalm2krsp0jwbxi5041w16wcn2mw8p7-lightdm-1.28.0
```
