From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kid3: 3.5.1 -> 3.6.0
Date: Thu, 22 Mar 2018 21:34:53 +0000
Message-ID: <37660.c375465318@nixpkgs.nixlore.dev>
In-Reply-To: <37660@nixpkgs.nixlore.dev>
References: <37660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37660#issuecomment-375465318
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37660&attempt_id=ed030dd6-7638-4366-833e-b0b360fdc28a)

Attempted: kid3

Partial log (click to expand)
```
shrinking /nix/store/b7qyswz8glvmami13ij30d7xxsi6631n-kid3-3.6.0/lib/kid3/plugins/libmusicbrainzimport.so
shrinking /nix/store/b7qyswz8glvmami13ij30d7xxsi6631n-kid3-3.6.0/lib/kid3/plugins/liboggflacmetadata.so
shrinking /nix/store/b7qyswz8glvmami13ij30d7xxsi6631n-kid3-3.6.0/lib/kid3/plugins/libtaglibmetadata.so
shrinking /nix/store/b7qyswz8glvmami13ij30d7xxsi6631n-kid3-3.6.0/lib/kid3/plugins/libacoustidimport.so
gzipping man pages under /nix/store/b7qyswz8glvmami13ij30d7xxsi6631n-kid3-3.6.0/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/b7qyswz8glvmami13ij30d7xxsi6631n-kid3-3.6.0/lib  /nix/store/b7qyswz8glvmami13ij30d7xxsi6631n-kid3-3.6.0/bin
patching script interpreter paths in /nix/store/b7qyswz8glvmami13ij30d7xxsi6631n-kid3-3.6.0
checking for references to /build in /nix/store/b7qyswz8glvmami13ij30d7xxsi6631n-kid3-3.6.0...
/nix/store/b7qyswz8glvmami13ij30d7xxsi6631n-kid3-3.6.0
```
