From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yank: 0.8.3 -> 1.0.0
Date: Thu, 20 Sep 2018 05:09:38 +0000
Message-ID: <46926.c423041944@nixpkgs.nixlore.dev>
In-Reply-To: <46926@nixpkgs.nixlore.dev>
References: <46926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46926#issuecomment-423041944
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46926&attempt_id=69af3032-0cd4-4547-98c6-35a15e523a27)

Attempted: yank

Partial log (click to expand)
```
install -m 0644 yank.1 /nix/store/bpbf0gkm5xslp16vkmnn0qyxp4spwc1m-yank-1.0.0/share/man/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bpbf0gkm5xslp16vkmnn0qyxp4spwc1m-yank-1.0.0
shrinking /nix/store/bpbf0gkm5xslp16vkmnn0qyxp4spwc1m-yank-1.0.0/bin/yank
gzipping man pages under /nix/store/bpbf0gkm5xslp16vkmnn0qyxp4spwc1m-yank-1.0.0/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bpbf0gkm5xslp16vkmnn0qyxp4spwc1m-yank-1.0.0/bin
patching script interpreter paths in /nix/store/bpbf0gkm5xslp16vkmnn0qyxp4spwc1m-yank-1.0.0
checking for references to /build in /nix/store/bpbf0gkm5xslp16vkmnn0qyxp4spwc1m-yank-1.0.0...
/nix/store/bpbf0gkm5xslp16vkmnn0qyxp4spwc1m-yank-1.0.0
```
