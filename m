From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owncloud91: 9.1.3 -> 10.0.7
Date: Wed, 21 Mar 2018 06:57:06 +0000
Message-ID: <37538.c374847695@nixpkgs.nixlore.dev>
In-Reply-To: <37538@nixpkgs.nixlore.dev>
References: <37538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37538#issuecomment-374847695
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37538&attempt_id=f5d5e709-a5fc-4b6c-a688-7228236b50f1)

Attempted: owncloud91

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c8p81wv8afhs19jca5vlcp0fjkvc9wkl-owncloud-10.0.7
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/c8p81wv8afhs19jca5vlcp0fjkvc9wkl-owncloud-10.0.7/lib
patching script interpreter paths in /nix/store/c8p81wv8afhs19jca5vlcp0fjkvc9wkl-owncloud-10.0.7
checking for references to /build in /nix/store/c8p81wv8afhs19jca5vlcp0fjkvc9wkl-owncloud-10.0.7...
/nix/store/c8p81wv8afhs19jca5vlcp0fjkvc9wkl-owncloud-10.0.7
```
