From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neap: init at 0.7.2
Date: Wed, 26 Sep 2018 15:44:44 +0000
Message-ID: <47393.c424765287@nixpkgs.nixlore.dev>
In-Reply-To: <47393@nixpkgs.nixlore.dev>
References: <47393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47393#issuecomment-424765287
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47393&attempt_id=d466b667-33ba-4127-a2e8-5a8ca1833a5a)

Attempted: neap

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
gzipping man pages under /nix/store/arzmmdxcwn9nkkag28w010mkb1xmps4r-neap-0.7.2/share/man/
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/arzmmdxcwn9nkkag28w010mkb1xmps4r-neap-0.7.2/bin
patching script interpreter paths in /nix/store/arzmmdxcwn9nkkag28w010mkb1xmps4r-neap-0.7.2
/nix/store/arzmmdxcwn9nkkag28w010mkb1xmps4r-neap-0.7.2/bin/neap: interpreter directive changed from "/usr/bin/python2" to "/nix/store/n1l7rs42a8idw195kqsw0slsg1pbmh17-python-2.7.15/bin/python2"
wrapping `/nix/store/arzmmdxcwn9nkkag28w010mkb1xmps4r-neap-0.7.2/bin/neap'...
/nix/store/arzmmdxcwn9nkkag28w010mkb1xmps4r-neap-0.7.2
```
