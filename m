From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proj: 4.9.3 -> 5.2.0
Date: Thu, 20 Sep 2018 13:27:15 +0000
Message-ID: <46971.c423182562@nixpkgs.nixlore.dev>
In-Reply-To: <46971@nixpkgs.nixlore.dev>
References: <46971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46971#issuecomment-423182562
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46971&attempt_id=f26df690-1a19-4cfa-b7c4-73308fb0a847)

Attempted: proj

Partial log (click to expand)
```
shrinking /nix/store/nhmhsp6a7i0rgdrz8qhinanm7k7y17cg-proj-5.2.0/bin/geod
shrinking /nix/store/nhmhsp6a7i0rgdrz8qhinanm7k7y17cg-proj-5.2.0/bin/nad2bin
shrinking /nix/store/nhmhsp6a7i0rgdrz8qhinanm7k7y17cg-proj-5.2.0/bin/proj
shrinking /nix/store/nhmhsp6a7i0rgdrz8qhinanm7k7y17cg-proj-5.2.0/lib/libproj.so.13.1.1
gzipping man pages under /nix/store/nhmhsp6a7i0rgdrz8qhinanm7k7y17cg-proj-5.2.0/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nhmhsp6a7i0rgdrz8qhinanm7k7y17cg-proj-5.2.0/lib  /nix/store/nhmhsp6a7i0rgdrz8qhinanm7k7y17cg-proj-5.2.0/bin
patching script interpreter paths in /nix/store/nhmhsp6a7i0rgdrz8qhinanm7k7y17cg-proj-5.2.0
checking for references to /build in /nix/store/nhmhsp6a7i0rgdrz8qhinanm7k7y17cg-proj-5.2.0...
/nix/store/nhmhsp6a7i0rgdrz8qhinanm7k7y17cg-proj-5.2.0
```
