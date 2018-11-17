From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exiv2: backport 0.27-rc1 to 18.09
Date: Sat, 17 Nov 2018 14:03:50 +0000
Message-ID: <50497.c439619323@nixpkgs.nixlore.dev>
In-Reply-To: <50497@nixpkgs.nixlore.dev>
References: <50497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50497#issuecomment-439619323
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50497&attempt_id=74777268-fd16-4f92-a0f9-e98f40513743)

Attempted: exiv2

Partial log (click to expand)
```
gzipping man pages under /nix/store/k0fgqq5i6rq0byinr4vych434p10h3i5-exiv2-0.27-rc1/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k0fgqq5i6rq0byinr4vych434p10h3i5-exiv2-0.27-rc1/lib  /nix/store/k0fgqq5i6rq0byinr4vych434p10h3i5-exiv2-0.27-rc1/bin
patching script interpreter paths in /nix/store/k0fgqq5i6rq0byinr4vych434p10h3i5-exiv2-0.27-rc1
checking for references to /build in /nix/store/k0fgqq5i6rq0byinr4vych434p10h3i5-exiv2-0.27-rc1...
shrinking RPATHs of ELF executables and libraries in /nix/store/ig6y3k5865ykr98qbag93a8pbn3bm8hs-exiv2-0.27-rc1-dev
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ig6y3k5865ykr98qbag93a8pbn3bm8hs-exiv2-0.27-rc1-dev
checking for references to /build in /nix/store/ig6y3k5865ykr98qbag93a8pbn3bm8hs-exiv2-0.27-rc1-dev...
/nix/store/k0fgqq5i6rq0byinr4vych434p10h3i5-exiv2-0.27-rc1
```
