From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpqxx: 6.2.4 -> 6.2.5
Date: Sun, 14 Oct 2018 14:12:12 +0000
Message-ID: <48409.c429629718@nixpkgs.nixlore.dev>
In-Reply-To: <48409@nixpkgs.nixlore.dev>
References: <48409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48409#issuecomment-429629718
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48409&attempt_id=5a8030c9-4f99-44b0-8222-6baf11f1158a)

Attempted: libpqxx

Partial log (click to expand)
```
 /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/install -c -m 644 libpqxx.pc '/nix/store/sb4r6wcd5zhqhzkcnqixh83q2l3kwm6h-libpqxx-6.2.5/lib/pkgconfig'
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sb4r6wcd5zhqhzkcnqixh83q2l3kwm6h-libpqxx-6.2.5
shrinking /nix/store/sb4r6wcd5zhqhzkcnqixh83q2l3kwm6h-libpqxx-6.2.5/lib/libpqxx-6.2.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sb4r6wcd5zhqhzkcnqixh83q2l3kwm6h-libpqxx-6.2.5/lib
patching script interpreter paths in /nix/store/sb4r6wcd5zhqhzkcnqixh83q2l3kwm6h-libpqxx-6.2.5
checking for references to /build in /nix/store/sb4r6wcd5zhqhzkcnqixh83q2l3kwm6h-libpqxx-6.2.5...
```
