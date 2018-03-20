From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commonsCompress: 1.8.1 -> 1.16.1
Date: Tue, 20 Mar 2018 05:51:54 +0000
Message-ID: <37409.c374484301@nixpkgs.nixlore.dev>
In-Reply-To: <37409@nixpkgs.nixlore.dev>
References: <37409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37409#issuecomment-374484301
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37409&attempt_id=28740a81-6103-4a55-b92f-351d843832a8)

Attempted: commonsCompress

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bkj0f3csgr7z46ancws66bzgcxpamq8x-commons-compress-1.16.1
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/bkj0f3csgr7z46ancws66bzgcxpamq8x-commons-compress-1.16.1
checking for references to /tmp/nix-build-commons-compress-1.16.1.drv-0 in /nix/store/bkj0f3csgr7z46ancws66bzgcxpamq8x-commons-compress-1.16.1...
/nix/store/bkj0f3csgr7z46ancws66bzgcxpamq8x-commons-compress-1.16.1
```
