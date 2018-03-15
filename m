From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsolv: 0.6.32 -> 0.6.33
Date: Thu, 15 Mar 2018 01:50:30 +0000
Message-ID: <37051.c373233317@nixpkgs.nixlore.dev>
In-Reply-To: <37051@nixpkgs.nixlore.dev>
References: <37051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37051#issuecomment-373233317
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37051&attempt_id=2f6e9553-7846-4b96-8f80-01c69ba928bc)

Attempted: libsolv

Partial log (click to expand)
```
shrinking /nix/store/qrx54k5d7x10525872inmmqir4f9bxng-libsolv-0.6.33/bin/updateinfoxml2solv
shrinking /nix/store/qrx54k5d7x10525872inmmqir4f9bxng-libsolv-0.6.33/bin/installcheck
gzipping man pages under /nix/store/qrx54k5d7x10525872inmmqir4f9bxng-libsolv-0.6.33/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qrx54k5d7x10525872inmmqir4f9bxng-libsolv-0.6.33/lib64  /nix/store/qrx54k5d7x10525872inmmqir4f9bxng-libsolv-0.6.33/bin
patching script interpreter paths in /nix/store/qrx54k5d7x10525872inmmqir4f9bxng-libsolv-0.6.33
/nix/store/qrx54k5d7x10525872inmmqir4f9bxng-libsolv-0.6.33/bin/repo2solv.sh: interpreter directive changed from " /bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/qrx54k5d7x10525872inmmqir4f9bxng-libsolv-0.6.33...
moving /nix/store/qrx54k5d7x10525872inmmqir4f9bxng-libsolv-0.6.33/lib64/* to /nix/store/qrx54k5d7x10525872inmmqir4f9bxng-libsolv-0.6.33/lib
/nix/store/qrx54k5d7x10525872inmmqir4f9bxng-libsolv-0.6.33
```
