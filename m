From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pari: 2.9.3 -> 2.9.4
Date: Wed, 28 Feb 2018 11:31:24 +0000
Message-ID: <35952.c369211692@nixpkgs.nixlore.dev>
In-Reply-To: <35952@nixpkgs.nixlore.dev>
References: <35952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35952#issuecomment-369211692
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35952&attempt_id=a88cb049-092b-4baa-ae0e-8762b83b7d7a)

Partial log (click to expand)
```
shrinking /nix/store/44fj711w6pfymkkh7z8r40pgbfwwwiiy-pari-2.9.4/bin/gp-2.9
shrinking /nix/store/44fj711w6pfymkkh7z8r40pgbfwwwiiy-pari-2.9.4/lib/libpari-gmp-tls.so.2.9.4
gzipping man pages under /nix/store/44fj711w6pfymkkh7z8r40pgbfwwwiiy-pari-2.9.4/share/man/
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/44fj711w6pfymkkh7z8r40pgbfwwwiiy-pari-2.9.4/lib  /nix/store/44fj711w6pfymkkh7z8r40pgbfwwwiiy-pari-2.9.4/bin
patching script interpreter paths in /nix/store/44fj711w6pfymkkh7z8r40pgbfwwwiiy-pari-2.9.4
/nix/store/44fj711w6pfymkkh7z8r40pgbfwwwiiy-pari-2.9.4/share/pari/misc/xgp: interpreter directive changed from "/bin/sh" to "/nix/store/xb5jmm0qvf472sa1v2s4aqakfr7lrw33-bash-4.4-p12/bin/sh"
/nix/store/44fj711w6pfymkkh7z8r40pgbfwwwiiy-pari-2.9.4/share/pari/misc/gpflog: interpreter directive changed from "/bin/sh" to "/nix/store/xb5jmm0qvf472sa1v2s4aqakfr7lrw33-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/44fj711w6pfymkkh7z8r40pgbfwwwiiy-pari-2.9.4...
/nix/store/44fj711w6pfymkkh7z8r40pgbfwwwiiy-pari-2.9.4
```
