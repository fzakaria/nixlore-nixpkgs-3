From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python.pkgs.irc: 14.2.2 -> 16.4
Date: Mon, 03 Sep 2018 00:28:27 +0000
Message-ID: <45964.c417971243@nixpkgs.nixlore.dev>
In-Reply-To: <45964@nixpkgs.nixlore.dev>
References: <45964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45964#issuecomment-417971243
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45964&attempt_id=106ef3f0-c094-417b-adb8-c85afa2409fe)

Attempted: python.pkgs.irc, python3.pkgs.irc

Partial log (click to expand)
```
Successfully installed irc-16.4
/build/irc-16.4
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3cszviqbi1l2zcq3f0invkmyvy9g69vd-python3.6-irc-16.4
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3cszviqbi1l2zcq3f0invkmyvy9g69vd-python3.6-irc-16.4/lib
patching script interpreter paths in /nix/store/3cszviqbi1l2zcq3f0invkmyvy9g69vd-python3.6-irc-16.4
checking for references to /build in /nix/store/3cszviqbi1l2zcq3f0invkmyvy9g69vd-python3.6-irc-16.4...
/nix/store/4svqmqcf9fy6grgmm1qyg2inbg9g17f0-python2.7-irc-16.4
/nix/store/3cszviqbi1l2zcq3f0invkmyvy9g69vd-python3.6-irc-16.4
```
