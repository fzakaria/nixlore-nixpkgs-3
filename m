From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yank: 0.8.3 -> 1.0.0
Date: Thu, 20 Sep 2018 05:09:34 +0000
Message-ID: <46926.c423041934@nixpkgs.nixlore.dev>
In-Reply-To: <46926@nixpkgs.nixlore.dev>
References: <46926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46926#issuecomment-423041934
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46926&attempt_id=d97e91ab-31ff-44d1-8df4-e0650f3bfb98)

Attempted: yank

Partial log (click to expand)
```
installing
install flags: SHELL=/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash YANKCMD=/nix/store/nx9lvzmxi9lfx59zfghvkh4fp5ddql69-xsel-unstable-2016-09-02/bin/xsel PREFIX=\$\(out\) install
install -s -m 0755 yank /nix/store/n9qs3naqq7rlld5964s41rjkk38d6xil-yank-1.0.0/bin
install -m 0644 yank.1 /nix/store/n9qs3naqq7rlld5964s41rjkk38d6xil-yank-1.0.0/share/man/man1
post-installation fixup
gzipping man pages under /nix/store/n9qs3naqq7rlld5964s41rjkk38d6xil-yank-1.0.0/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/n9qs3naqq7rlld5964s41rjkk38d6xil-yank-1.0.0/bin
patching script interpreter paths in /nix/store/n9qs3naqq7rlld5964s41rjkk38d6xil-yank-1.0.0
/nix/store/n9qs3naqq7rlld5964s41rjkk38d6xil-yank-1.0.0
```
