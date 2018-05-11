From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler_utils: 0.63.0 -> 0.64.0
Date: Fri, 11 May 2018 09:00:49 +0000
Message-ID: <40327.c388305667@nixpkgs.nixlore.dev>
In-Reply-To: <40327@nixpkgs.nixlore.dev>
References: <40327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40327#issuecomment-388305667
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40327&attempt_id=6250efde-d364-49ca-bc3e-841e92bfd1bc)

Attempted: poppler_utils

Partial log (click to expand)
```
gzipping man pages under /nix/store/p3w7gnagsza73360a5l5lrj4fbwjfl2y-poppler-utils-0.64.0/share/man/
strip is /nix/store/w5sr51ad8kkm1smf8pxz5nfca271vzkw-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p3w7gnagsza73360a5l5lrj4fbwjfl2y-poppler-utils-0.64.0/lib  /nix/store/p3w7gnagsza73360a5l5lrj4fbwjfl2y-poppler-utils-0.64.0/bin
patching script interpreter paths in /nix/store/p3w7gnagsza73360a5l5lrj4fbwjfl2y-poppler-utils-0.64.0
checking for references to /build in /nix/store/p3w7gnagsza73360a5l5lrj4fbwjfl2y-poppler-utils-0.64.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/rg7lhfq7v8x8cavpzpc9qaby0pjmssyd-poppler-utils-0.64.0-dev
strip is /nix/store/w5sr51ad8kkm1smf8pxz5nfca271vzkw-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rg7lhfq7v8x8cavpzpc9qaby0pjmssyd-poppler-utils-0.64.0-dev/lib
patching script interpreter paths in /nix/store/rg7lhfq7v8x8cavpzpc9qaby0pjmssyd-poppler-utils-0.64.0-dev
checking for references to /build in /nix/store/rg7lhfq7v8x8cavpzpc9qaby0pjmssyd-poppler-utils-0.64.0-dev...
```
