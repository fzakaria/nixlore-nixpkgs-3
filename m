From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordic: fix sha256 hash
Date: Fri, 30 Nov 2018 18:00:45 +0000
Message-ID: <51290.c443287291@nixpkgs.nixlore.dev>
In-Reply-To: <51290@nixpkgs.nixlore.dev>
References: <51290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51290#issuecomment-443287291
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51290&attempt_id=3ecfea0a-86e3-4534-8159-208da3619cd5)

Attempted: nordic

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kf4p4y5vsjzvdbhfzmlijgmw5bqjg7kf-nordic-1.3.0
strip is /nix/store/6s8dkfj3irwv52cap2hd9k7gaddklfs1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/kf4p4y5vsjzvdbhfzmlijgmw5bqjg7kf-nordic-1.3.0
checking for references to /build/ in /nix/store/kf4p4y5vsjzvdbhfzmlijgmw5bqjg7kf-nordic-1.3.0...
/nix/store/kf4p4y5vsjzvdbhfzmlijgmw5bqjg7kf-nordic-1.3.0
```
