From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rhash: 2018-02-05 -> 1.3.6
Date: Tue, 18 Sep 2018 22:15:53 +0000
Message-ID: <46869.c422575885@nixpkgs.nixlore.dev>
In-Reply-To: <46869@nixpkgs.nixlore.dev>
References: <46869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46869#issuecomment-422575885
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46869&attempt_id=cf21c8c5-369d-4760-b467-e89d3cec7541)

Attempted: rhash

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xj3xh38cp38dzkh6dbvf68jraqb3l1ll-rhash-1.3.6
shrinking /nix/store/xj3xh38cp38dzkh6dbvf68jraqb3l1ll-rhash-1.3.6/lib/librhash.so.0
shrinking /nix/store/xj3xh38cp38dzkh6dbvf68jraqb3l1ll-rhash-1.3.6/bin/rhash
gzipping man pages under /nix/store/xj3xh38cp38dzkh6dbvf68jraqb3l1ll-rhash-1.3.6/share/man/
strip is /nix/store/hbmjbqjmsscaz9mdfm32jrcxasxfihnv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xj3xh38cp38dzkh6dbvf68jraqb3l1ll-rhash-1.3.6/lib  /nix/store/xj3xh38cp38dzkh6dbvf68jraqb3l1ll-rhash-1.3.6/bin
patching script interpreter paths in /nix/store/xj3xh38cp38dzkh6dbvf68jraqb3l1ll-rhash-1.3.6
checking for references to /build in /nix/store/xj3xh38cp38dzkh6dbvf68jraqb3l1ll-rhash-1.3.6...
/nix/store/xj3xh38cp38dzkh6dbvf68jraqb3l1ll-rhash-1.3.6
```
