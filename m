From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xsecurelock: add extra derivation parameter and NixOS module
Date: Sat, 29 Sep 2018 06:00:32 +0000
Message-ID: <47263.c425618980@nixpkgs.nixlore.dev>
In-Reply-To: <47263@nixpkgs.nixlore.dev>
References: <47263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47263#issuecomment-425618980
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47263&attempt_id=e639f9c9-1538-4146-8521-bc831cb11785)

Attempted: xsecurelock

Partial log (click to expand)
```
shrinking /nix/store/61p4d8j0xkpxdsig2z83px2l5h8njb5c-xsecurelock-1.1/bin/xsecurelock
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/61p4d8j0xkpxdsig2z83px2l5h8njb5c-xsecurelock-1.1/libexec  /nix/store/61p4d8j0xkpxdsig2z83px2l5h8njb5c-xsecurelock-1.1/bin
patching script interpreter paths in /nix/store/61p4d8j0xkpxdsig2z83px2l5h8njb5c-xsecurelock-1.1
/nix/store/61p4d8j0xkpxdsig2z83px2l5h8njb5c-xsecurelock-1.1/libexec/xsecurelock/saver_xscreensaver: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/61p4d8j0xkpxdsig2z83px2l5h8njb5c-xsecurelock-1.1/libexec/xsecurelock/auth_pamtester: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/61p4d8j0xkpxdsig2z83px2l5h8njb5c-xsecurelock-1.1/libexec/xsecurelock/auth_htpasswd: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/61p4d8j0xkpxdsig2z83px2l5h8njb5c-xsecurelock-1.1/libexec/xsecurelock/saver_blank: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/61p4d8j0xkpxdsig2z83px2l5h8njb5c-xsecurelock-1.1...
/nix/store/61p4d8j0xkpxdsig2z83px2l5h8njb5c-xsecurelock-1.1
```
