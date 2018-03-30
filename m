From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurial: 4.5 -> 4.5.2
Date: Fri, 30 Mar 2018 05:34:30 +0000
Message-ID: <37219.c377449667@nixpkgs.nixlore.dev>
In-Reply-To: <37219@nixpkgs.nixlore.dev>
References: <37219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37219#issuecomment-377449667
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37219&attempt_id=d4e38855-95b4-407a-8217-2692175b8491)

Attempted: mercurial

Partial log (click to expand)
```
shrinking /nix/store/p7x5cs6bf76c21qwzw4mxnmc77qzabvf-mercurial-4.5.2/lib/python2.7/site-packages/mercurial/zstd.so
shrinking /nix/store/p7x5cs6bf76c21qwzw4mxnmc77qzabvf-mercurial-4.5.2/lib/python2.7/site-packages/hgext/fsmonitor/pywatchman/bser.so
gzipping man pages under /nix/store/p7x5cs6bf76c21qwzw4mxnmc77qzabvf-mercurial-4.5.2/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p7x5cs6bf76c21qwzw4mxnmc77qzabvf-mercurial-4.5.2/lib  /nix/store/p7x5cs6bf76c21qwzw4mxnmc77qzabvf-mercurial-4.5.2/bin
patching script interpreter paths in /nix/store/p7x5cs6bf76c21qwzw4mxnmc77qzabvf-mercurial-4.5.2
/nix/store/p7x5cs6bf76c21qwzw4mxnmc77qzabvf-mercurial-4.5.2/share/cgi-bin/hgweb.cgi: interpreter directive changed from "/usr/bin/env python" to "/nix/store/ivdcnkynqa01bq6n1srwi1kpjnawifkd-python-2.7.14/bin/python"
checking for references to /tmp/nix-build-mercurial-4.5.2.drv-0 in /nix/store/p7x5cs6bf76c21qwzw4mxnmc77qzabvf-mercurial-4.5.2...
wrapping `/nix/store/p7x5cs6bf76c21qwzw4mxnmc77qzabvf-mercurial-4.5.2/bin/.hg-wrapped'...
/nix/store/p7x5cs6bf76c21qwzw4mxnmc77qzabvf-mercurial-4.5.2
```
