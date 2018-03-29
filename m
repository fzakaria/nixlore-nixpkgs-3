From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] untex: 1.2 -> 1.3
Date: Thu, 29 Mar 2018 15:16:05 +0000
Message-ID: <38045.c377269202@nixpkgs.nixlore.dev>
In-Reply-To: <38045@nixpkgs.nixlore.dev>
References: <38045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38045#issuecomment-377269202
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38045&attempt_id=5f18adcd-aea7-4b1a-826d-6f9e2e6df1af)

Attempted: untex

Partial log (click to expand)
```
cp untex /nix/store/fz4zps2avqs05bcxap3vkzai6wxbrk3j-untex-1.3/bin
chmod 755 /nix/store/fz4zps2avqs05bcxap3vkzai6wxbrk3j-untex-1.3/bin/untex
cp untex.man /nix/store/fz4zps2avqs05bcxap3vkzai6wxbrk3j-untex-1.3/share/man/man1/untex.1
chmod 644 /nix/store/fz4zps2avqs05bcxap3vkzai6wxbrk3j-untex-1.3/share/man/man1/untex.1
post-installation fixup
gzipping man pages under /nix/store/fz4zps2avqs05bcxap3vkzai6wxbrk3j-untex-1.3/share/man/
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/fz4zps2avqs05bcxap3vkzai6wxbrk3j-untex-1.3/bin
patching script interpreter paths in /nix/store/fz4zps2avqs05bcxap3vkzai6wxbrk3j-untex-1.3
/nix/store/fz4zps2avqs05bcxap3vkzai6wxbrk3j-untex-1.3
```
