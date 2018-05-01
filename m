From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kid3: qt5 support
Date: Tue, 01 May 2018 19:34:55 +0000
Message-ID: <39827.c385766573@nixpkgs.nixlore.dev>
In-Reply-To: <39827@nixpkgs.nixlore.dev>
References: <39827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39827#issuecomment-385766573
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39827&attempt_id=06bcad2c-4bdc-4f08-80ca-b257efbcf9b2)

Attempted: kid3

Partial log (click to expand)
```
shrinking /nix/store/9dvyvx7a0jkrbdc8z9sd461mnkfq3f7x-kid3-3.6.1/lib/kid3/plugins/libfreedbimport.so
shrinking /nix/store/9dvyvx7a0jkrbdc8z9sd461mnkfq3f7x-kid3-3.6.1/lib/kid3/plugins/libdiscogsimport.so
shrinking /nix/store/9dvyvx7a0jkrbdc8z9sd461mnkfq3f7x-kid3-3.6.1/lib/kid3/plugins/libamazonimport.so
gzipping man pages under /nix/store/9dvyvx7a0jkrbdc8z9sd461mnkfq3f7x-kid3-3.6.1/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9dvyvx7a0jkrbdc8z9sd461mnkfq3f7x-kid3-3.6.1/lib  /nix/store/9dvyvx7a0jkrbdc8z9sd461mnkfq3f7x-kid3-3.6.1/bin
patching script interpreter paths in /nix/store/9dvyvx7a0jkrbdc8z9sd461mnkfq3f7x-kid3-3.6.1
checking for references to /build in /nix/store/9dvyvx7a0jkrbdc8z9sd461mnkfq3f7x-kid3-3.6.1...
postPatchMkspecs
/nix/store/9dvyvx7a0jkrbdc8z9sd461mnkfq3f7x-kid3-3.6.1
```
