From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] serd: 0.28.0 -> 0.30.0
Date: Tue, 21 Aug 2018 18:14:05 +0000
Message-ID: <44687.c414770878@nixpkgs.nixlore.dev>
In-Reply-To: <44687@nixpkgs.nixlore.dev>
References: <44687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44687#issuecomment-414770878
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44687&attempt_id=10caee1a-b1ef-4ee5-845b-a648fdc9d8f9)

Attempted: serd

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/38868w2rrpscc42x7dmd1401lkn58iiv-serd-0.30.0
shrinking /nix/store/38868w2rrpscc42x7dmd1401lkn58iiv-serd-0.30.0/bin/serdi
shrinking /nix/store/38868w2rrpscc42x7dmd1401lkn58iiv-serd-0.30.0/lib/libserd-0.so.0.30.0
gzipping man pages under /nix/store/38868w2rrpscc42x7dmd1401lkn58iiv-serd-0.30.0/share/man/
/nix/store/n46a0fr3h4nhj5rhg557ly7idmxpmrjq-binutils-2.30/bin/strip is /nix/store/n46a0fr3h4nhj5rhg557ly7idmxpmrjq-binutils-2.30/bin/strip
stripping (with command /nix/store/n46a0fr3h4nhj5rhg557ly7idmxpmrjq-binutils-2.30/bin/strip and flags -S) in /nix/store/38868w2rrpscc42x7dmd1401lkn58iiv-serd-0.30.0/lib  /nix/store/38868w2rrpscc42x7dmd1401lkn58iiv-serd-0.30.0/bin
patching script interpreter paths in /nix/store/38868w2rrpscc42x7dmd1401lkn58iiv-serd-0.30.0
checking for references to /build in /nix/store/38868w2rrpscc42x7dmd1401lkn58iiv-serd-0.30.0...
/nix/store/38868w2rrpscc42x7dmd1401lkn58iiv-serd-0.30.0
```
