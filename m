From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yank: 0.8.2 -> 0.8.3
Date: Wed, 28 Feb 2018 05:20:12 +0000
Message-ID: <36098.c369124953@nixpkgs.nixlore.dev>
In-Reply-To: <36098@nixpkgs.nixlore.dev>
References: <36098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36098#issuecomment-369124953
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36098&attempt_id=333d5aef-f3f7-46de-ac5f-20435974b21f)

Partial log (click to expand)
```
installing
install flags: install SHELL=/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash YANKCMD=/nix/store/lsscn740yb5m0ri7kah03b0qxs8i3y0i-xsel-unstable-2016-09-02/bin/xsel PREFIX=\$\(out\)
install -s -m 0755 yank /nix/store/k7r152dkyjpxh417lb1a8085dhiflgyj-yank-0.8.3/bin
install -m 0644 yank.1 /nix/store/k7r152dkyjpxh417lb1a8085dhiflgyj-yank-0.8.3/share/man/man1
post-installation fixup
gzipping man pages under /nix/store/k7r152dkyjpxh417lb1a8085dhiflgyj-yank-0.8.3/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/k7r152dkyjpxh417lb1a8085dhiflgyj-yank-0.8.3/bin
patching script interpreter paths in /nix/store/k7r152dkyjpxh417lb1a8085dhiflgyj-yank-0.8.3
/nix/store/k7r152dkyjpxh417lb1a8085dhiflgyj-yank-0.8.3
```
