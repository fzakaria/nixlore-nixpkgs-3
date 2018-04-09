From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.16.2 -> 2.17.0
Date: Mon, 09 Apr 2018 12:04:11 +0000
Message-ID: <38636.c379728504@nixpkgs.nixlore.dev>
In-Reply-To: <38636@nixpkgs.nixlore.dev>
References: <38636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38636#issuecomment-379728504
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38636&attempt_id=34b0cba7-464e-4e1d-ab3d-c15b7fef0a7c)

Attempted: gitAndTools.git-annex

Partial log (click to expand)
```
post-installation fixup
Moving /nix/store/nimj3gy33a9yw048psdwinb59hmilfzd-git-annex-6.20180316/share/doc to /nix/store/1rafg2b43kk4052qrip7invl4ay6fzzw-git-annex-6.20180316-doc/share/doc
rmdir: failed to remove '/nix/store/nimj3gy33a9yw048psdwinb59hmilfzd-git-annex-6.20180316/share': Directory not empty
gzipping man pages under /nix/store/nimj3gy33a9yw048psdwinb59hmilfzd-git-annex-6.20180316/share/man/
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/nimj3gy33a9yw048psdwinb59hmilfzd-git-annex-6.20180316/lib  /nix/store/nimj3gy33a9yw048psdwinb59hmilfzd-git-annex-6.20180316/bin
patching script interpreter paths in /nix/store/nimj3gy33a9yw048psdwinb59hmilfzd-git-annex-6.20180316
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/1rafg2b43kk4052qrip7invl4ay6fzzw-git-annex-6.20180316-doc
/nix/store/nimj3gy33a9yw048psdwinb59hmilfzd-git-annex-6.20180316
```
