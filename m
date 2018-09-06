From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sec: 2.7.12 -> 2.8.0
Date: Thu, 06 Sep 2018 20:18:34 +0000
Message-ID: <46199.c419227360@nixpkgs.nixlore.dev>
In-Reply-To: <46199@nixpkgs.nixlore.dev>
References: <46199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46199#issuecomment-419227360
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46199&attempt_id=134a35fd-4caa-40e1-9167-d6c198f18dd2)

Attempted: sec

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
gzipping man pages under /nix/store/b8801mv011bklzbd6mbzkz3kp94zh83a-sec-2.8.0/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/b8801mv011bklzbd6mbzkz3kp94zh83a-sec-2.8.0/bin
patching script interpreter paths in /nix/store/b8801mv011bklzbd6mbzkz3kp94zh83a-sec-2.8.0
/nix/store/b8801mv011bklzbd6mbzkz3kp94zh83a-sec-2.8.0/bin/sec: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/xhir85mv5mfwdkbisnx3bl9h6agjmix4-perl-5.28.0/bin/perl -w"
/nix/store/b8801mv011bklzbd6mbzkz3kp94zh83a-sec-2.8.0
```
