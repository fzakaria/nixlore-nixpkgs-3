From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitcoin: 0.15.1 -> 0.16.0
Date: Thu, 01 Mar 2018 15:31:35 +0000
Message-ID: <36121.c369629023@nixpkgs.nixlore.dev>
In-Reply-To: <36121@nixpkgs.nixlore.dev>
References: <36121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36121#issuecomment-369629023
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36121&attempt_id=30953192-3c58-4977-bc80-d6dbb2dd33c6)

Partial log (click to expand)
```
shrinking /nix/store/a848mzv0m2fh60p06yjnc0jd4kah9nh1-bitcoin-0.16.0/bin/test_bitcoin-qt
shrinking /nix/store/a848mzv0m2fh60p06yjnc0jd4kah9nh1-bitcoin-0.16.0/bin/test_bitcoin
shrinking /nix/store/a848mzv0m2fh60p06yjnc0jd4kah9nh1-bitcoin-0.16.0/lib/libbitcoinconsensus.so.0.0.0
gzipping man pages under /nix/store/a848mzv0m2fh60p06yjnc0jd4kah9nh1-bitcoin-0.16.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/a848mzv0m2fh60p06yjnc0jd4kah9nh1-bitcoin-0.16.0/lib  /nix/store/a848mzv0m2fh60p06yjnc0jd4kah9nh1-bitcoin-0.16.0/bin 
patching script interpreter paths in /nix/store/a848mzv0m2fh60p06yjnc0jd4kah9nh1-bitcoin-0.16.0
checking for references to /tmp/nix-build-bitcoin-0.16.0.drv-0 in /nix/store/a848mzv0m2fh60p06yjnc0jd4kah9nh1-bitcoin-0.16.0...
postPatchMkspecs
/nix/store/a848mzv0m2fh60p06yjnc0jd4kah9nh1-bitcoin-0.16.0
```
