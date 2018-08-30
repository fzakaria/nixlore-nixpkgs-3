From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfs-utils: 2.1.1 -> 2.3.2
Date: Thu, 30 Aug 2018 20:25:05 +0000
Message-ID: <45807.c417455481@nixpkgs.nixlore.dev>
In-Reply-To: <45807@nixpkgs.nixlore.dev>
References: <45807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45807#issuecomment-417455481
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45807&attempt_id=a8430c85-76a8-4c63-b47d-c6f8b2903976)

Attempted: nfs-utils

Partial log (click to expand)
```
shrinking /nix/store/hig63f3zkrv7l7iva8m6klzn9k7k1i2m-nfs-utils-2.3.2/lib/libnfsidmap/nsswitch.so
shrinking /nix/store/hig63f3zkrv7l7iva8m6klzn9k7k1i2m-nfs-utils-2.3.2/lib/libnfsidmap.so.1.0.0
gzipping man pages under /nix/store/hig63f3zkrv7l7iva8m6klzn9k7k1i2m-nfs-utils-2.3.2/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hig63f3zkrv7l7iva8m6klzn9k7k1i2m-nfs-utils-2.3.2/lib  /nix/store/hig63f3zkrv7l7iva8m6klzn9k7k1i2m-nfs-utils-2.3.2/bin
patching script interpreter paths in /nix/store/hig63f3zkrv7l7iva8m6klzn9k7k1i2m-nfs-utils-2.3.2
/nix/store/hig63f3zkrv7l7iva8m6klzn9k7k1i2m-nfs-utils-2.3.2/bin/osd_login: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/hig63f3zkrv7l7iva8m6klzn9k7k1i2m-nfs-utils-2.3.2/bin/start-statd: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/hig63f3zkrv7l7iva8m6klzn9k7k1i2m-nfs-utils-2.3.2...
/nix/store/hig63f3zkrv7l7iva8m6klzn9k7k1i2m-nfs-utils-2.3.2
```
