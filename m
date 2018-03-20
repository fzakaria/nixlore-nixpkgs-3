From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copyq: 3.1.2 -> 3.3.0
Date: Tue, 20 Mar 2018 06:24:14 +0000
Message-ID: <37411.c374489343@nixpkgs.nixlore.dev>
In-Reply-To: <37411@nixpkgs.nixlore.dev>
References: <37411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37411#issuecomment-374489343
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37411&attempt_id=78400779-ffe5-4ef6-886b-5e059a14d48d)

Attempted: copyq

Partial log (click to expand)
```
shrinking /nix/store/k4c9c55rv4apa15zc6miq3j4wya216ya-CopyQ-3.3.0/lib/copyq/plugins/libitemsync.so
shrinking /nix/store/k4c9c55rv4apa15zc6miq3j4wya216ya-CopyQ-3.3.0/lib/copyq/plugins/libitemimage.so
shrinking /nix/store/k4c9c55rv4apa15zc6miq3j4wya216ya-CopyQ-3.3.0/lib/copyq/plugins/libitempinned.so
gzipping man pages under /nix/store/k4c9c55rv4apa15zc6miq3j4wya216ya-CopyQ-3.3.0/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/k4c9c55rv4apa15zc6miq3j4wya216ya-CopyQ-3.3.0/lib  /nix/store/k4c9c55rv4apa15zc6miq3j4wya216ya-CopyQ-3.3.0/bin
patching script interpreter paths in /nix/store/k4c9c55rv4apa15zc6miq3j4wya216ya-CopyQ-3.3.0
checking for references to /tmp/nix-build-CopyQ-3.3.0.drv-0 in /nix/store/k4c9c55rv4apa15zc6miq3j4wya216ya-CopyQ-3.3.0...
postPatchMkspecs
/nix/store/k4c9c55rv4apa15zc6miq3j4wya216ya-CopyQ-3.3.0
```
