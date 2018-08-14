From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] add licenses: alsa[Utils,Tools,Oss], altermime
Date: Tue, 14 Aug 2018 13:01:41 +0000
Message-ID: <45023.c412863520@nixpkgs.nixlore.dev>
In-Reply-To: <45023@nixpkgs.nixlore.dev>
References: <45023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45023#issuecomment-412863520
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45023&attempt_id=4f06ea29-cccd-4f13-9e91-569485b7a727)

Attempted: alsaOss

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/d7dlcc8ypwl53qxhzci9krw9p0yv1fww-alsa-oss-1.1.6
shrinking /nix/store/d7dlcc8ypwl53qxhzci9krw9p0yv1fww-alsa-oss-1.1.6/lib/libaoss.so.0.0.0
shrinking /nix/store/d7dlcc8ypwl53qxhzci9krw9p0yv1fww-alsa-oss-1.1.6/lib/libalsatoss.so.0.0.0
gzipping man pages under /nix/store/d7dlcc8ypwl53qxhzci9krw9p0yv1fww-alsa-oss-1.1.6/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d7dlcc8ypwl53qxhzci9krw9p0yv1fww-alsa-oss-1.1.6/lib  /nix/store/d7dlcc8ypwl53qxhzci9krw9p0yv1fww-alsa-oss-1.1.6/bin
patching script interpreter paths in /nix/store/d7dlcc8ypwl53qxhzci9krw9p0yv1fww-alsa-oss-1.1.6
/nix/store/d7dlcc8ypwl53qxhzci9krw9p0yv1fww-alsa-oss-1.1.6/bin/aoss: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/d7dlcc8ypwl53qxhzci9krw9p0yv1fww-alsa-oss-1.1.6...
/nix/store/d7dlcc8ypwl53qxhzci9krw9p0yv1fww-alsa-oss-1.1.6
```
