From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autorevision: 1.20 -> 1.21
Date: Sun, 25 Feb 2018 11:33:34 +0000
Message-ID: <35525.c368302016@nixpkgs.nixlore.dev>
In-Reply-To: <35525@nixpkgs.nixlore.dev>
References: <35525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35525#issuecomment-368302016
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35525&attempt_id=f2d32ac7-acae-4e29-8e70-a545de12a4ba)

Partial log (click to expand)
```
install -m 755 autorevision "/nix/store/yxfbf4h9w3lpbz4pzvkicir1ixad4mzp-autorevision-1.21/bin/autorevision"
install -d "/nix/store/yxfbf4h9w3lpbz4pzvkicir1ixad4mzp-autorevision-1.21/share/man/man1"
install -m 644 autorevision.1.gz "/nix/store/yxfbf4h9w3lpbz4pzvkicir1ixad4mzp-autorevision-1.21/share/man/man1/autorevision.1.gz"
post-installation fixup
gzipping man pages under /nix/store/yxfbf4h9w3lpbz4pzvkicir1ixad4mzp-autorevision-1.21/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/yxfbf4h9w3lpbz4pzvkicir1ixad4mzp-autorevision-1.21/bin
patching script interpreter paths in /nix/store/yxfbf4h9w3lpbz4pzvkicir1ixad4mzp-autorevision-1.21
/nix/store/yxfbf4h9w3lpbz4pzvkicir1ixad4mzp-autorevision-1.21/bin/autorevision: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/yxfbf4h9w3lpbz4pzvkicir1ixad4mzp-autorevision-1.21
```
