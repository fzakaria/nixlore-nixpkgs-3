From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: 1.3.5 -> 1.3.6
Date: Sat, 06 Oct 2018 11:22:15 +0000
Message-ID: <47965.c427566189@nixpkgs.nixlore.dev>
In-Reply-To: <47965@nixpkgs.nixlore.dev>
References: <47965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47965#issuecomment-427566189
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47965&attempt_id=38b762f6-4c70-4e35-bf5a-2f24f6c6d164)

Attempted: zstd

Partial log (click to expand)
```
shrinking /nix/store/3m2n1nfcxq51r4n61akgv3sbav9dw5k4-zstd-1.3.6/bin/zstd
shrinking /nix/store/3m2n1nfcxq51r4n61akgv3sbav9dw5k4-zstd-1.3.6/lib/libzstd.so.1.3.6
gzipping man pages under /nix/store/3m2n1nfcxq51r4n61akgv3sbav9dw5k4-zstd-1.3.6/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3m2n1nfcxq51r4n61akgv3sbav9dw5k4-zstd-1.3.6/lib  /nix/store/3m2n1nfcxq51r4n61akgv3sbav9dw5k4-zstd-1.3.6/bin
patching script interpreter paths in /nix/store/3m2n1nfcxq51r4n61akgv3sbav9dw5k4-zstd-1.3.6
/nix/store/3m2n1nfcxq51r4n61akgv3sbav9dw5k4-zstd-1.3.6/bin/zstdgrep: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/3m2n1nfcxq51r4n61akgv3sbav9dw5k4-zstd-1.3.6/bin/zstdless: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/3m2n1nfcxq51r4n61akgv3sbav9dw5k4-zstd-1.3.6...
/nix/store/3m2n1nfcxq51r4n61akgv3sbav9dw5k4-zstd-1.3.6
```
