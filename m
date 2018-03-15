From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vnstat: 1.17 -> 1.18
Date: Thu, 15 Mar 2018 19:39:27 +0000
Message-ID: <37140.c373498545@nixpkgs.nixlore.dev>
In-Reply-To: <37140@nixpkgs.nixlore.dev>
References: <37140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37140#issuecomment-373498545
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37140&attempt_id=d20ee1a9-00e3-47de-80de-0b5679550d7e)

Attempted: vnstat

Partial log (click to expand)
```
shrinking /nix/store/zaidqa5gzm2wdfg0mrybj180k73jbkpq-vnstat-1.18/bin/vnstat
shrinking /nix/store/zaidqa5gzm2wdfg0mrybj180k73jbkpq-vnstat-1.18/bin/vnstati
shrinking /nix/store/zaidqa5gzm2wdfg0mrybj180k73jbkpq-vnstat-1.18/sbin/vnstatd
gzipping man pages under /nix/store/zaidqa5gzm2wdfg0mrybj180k73jbkpq-vnstat-1.18/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zaidqa5gzm2wdfg0mrybj180k73jbkpq-vnstat-1.18/bin  /nix/store/zaidqa5gzm2wdfg0mrybj180k73jbkpq-vnstat-1.18/sbin 
patching script interpreter paths in /nix/store/zaidqa5gzm2wdfg0mrybj180k73jbkpq-vnstat-1.18
checking for references to /tmp/nix-build-vnstat-1.18.drv-0 in /nix/store/zaidqa5gzm2wdfg0mrybj180k73jbkpq-vnstat-1.18...
moving /nix/store/zaidqa5gzm2wdfg0mrybj180k73jbkpq-vnstat-1.18/sbin/* to /nix/store/zaidqa5gzm2wdfg0mrybj180k73jbkpq-vnstat-1.18/bin
/nix/store/zaidqa5gzm2wdfg0mrybj180k73jbkpq-vnstat-1.18
```
