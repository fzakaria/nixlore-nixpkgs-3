From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mr: 1.20170129 -> 1.20180726
Date: Wed, 19 Sep 2018 14:00:41 +0000
Message-ID: <46887.c422815238@nixpkgs.nixlore.dev>
In-Reply-To: <46887@nixpkgs.nixlore.dev>
References: <46887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46887#issuecomment-422815238
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46887&attempt_id=c493b99c-68ad-4856-8ea9-cf17301cc91a)

Attempted: mr

Partial log (click to expand)
```
install -m0755 webcheckout /nix/store/b8vfi54fg64fqa5rrx07450mzc5swys3-mr-1.20180726/bin/
install -m0644 mr.1 /nix/store/b8vfi54fg64fqa5rrx07450mzc5swys3-mr-1.20180726/share/man/man1/
install -m0644 webcheckout.1 /nix/store/b8vfi54fg64fqa5rrx07450mzc5swys3-mr-1.20180726/share/man/man1/
install -m0644 lib/* /nix/store/b8vfi54fg64fqa5rrx07450mzc5swys3-mr-1.20180726/share/mr/
post-installation fixup
gzipping man pages under /nix/store/b8vfi54fg64fqa5rrx07450mzc5swys3-mr-1.20180726/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/b8vfi54fg64fqa5rrx07450mzc5swys3-mr-1.20180726/bin
patching script interpreter paths in /nix/store/b8vfi54fg64fqa5rrx07450mzc5swys3-mr-1.20180726
/nix/store/b8vfi54fg64fqa5rrx07450mzc5swys3-mr-1.20180726
```
