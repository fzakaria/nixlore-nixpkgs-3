From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hiawatha: 10.5 -> 10.7
Date: Tue, 27 Feb 2018 02:47:00 +0000
Message-ID: <35702.c368728321@nixpkgs.nixlore.dev>
In-Reply-To: <35702@nixpkgs.nixlore.dev>
References: <35702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35702#issuecomment-368728321
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35702&attempt_id=2754ef39-0032-4743-8d5e-e4d53af1dbaa)

Partial log (click to expand)
```
shrinking /nix/store/8svcf7nld0n3x81mkfy1fjfdcrwxha7w-hiawatha-10.7/lib/hiawatha/libmbedx509.so.2.6.0
shrinking /nix/store/8svcf7nld0n3x81mkfy1fjfdcrwxha7w-hiawatha-10.7/lib/hiawatha/libmbedtls.so.2.6.0
shrinking /nix/store/8svcf7nld0n3x81mkfy1fjfdcrwxha7w-hiawatha-10.7/bin/ssi-cgi
gzipping man pages under /nix/store/8svcf7nld0n3x81mkfy1fjfdcrwxha7w-hiawatha-10.7/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8svcf7nld0n3x81mkfy1fjfdcrwxha7w-hiawatha-10.7/lib  /nix/store/8svcf7nld0n3x81mkfy1fjfdcrwxha7w-hiawatha-10.7/bin  /nix/store/8svcf7nld0n3x81mkfy1fjfdcrwxha7w-hiawatha-10.7/sbin
patching script interpreter paths in /nix/store/8svcf7nld0n3x81mkfy1fjfdcrwxha7w-hiawatha-10.7
checking for references to /build in /nix/store/8svcf7nld0n3x81mkfy1fjfdcrwxha7w-hiawatha-10.7...
moving /nix/store/8svcf7nld0n3x81mkfy1fjfdcrwxha7w-hiawatha-10.7/sbin/* to /nix/store/8svcf7nld0n3x81mkfy1fjfdcrwxha7w-hiawatha-10.7/bin
/nix/store/8svcf7nld0n3x81mkfy1fjfdcrwxha7w-hiawatha-10.7
```
