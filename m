From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbuffer: 20180318 -> 20180625
Date: Fri, 07 Sep 2018 00:21:23 +0000
Message-ID: <46241.c419281765@nixpkgs.nixlore.dev>
In-Reply-To: <46241@nixpkgs.nixlore.dev>
References: <46241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46241#issuecomment-419281765
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46241&attempt_id=4a6bd3e6-6e06-4d35-ad11-59cc0f48a4e8)

Attempted: mbuffer

Partial log (click to expand)
```
/nix/store/ck0x3a6c5g3764cdsrds5h4bgy0xmfyp-coreutils-8.29/bin/install -c -m 644 mbuffer.1 /nix/store/dp5nb52wnrgjyfd0b3n4wjjwvzdfywfn-mbuffer-20180625/share/man/man1/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dp5nb52wnrgjyfd0b3n4wjjwvzdfywfn-mbuffer-20180625
shrinking /nix/store/dp5nb52wnrgjyfd0b3n4wjjwvzdfywfn-mbuffer-20180625/bin/mbuffer
gzipping man pages under /nix/store/dp5nb52wnrgjyfd0b3n4wjjwvzdfywfn-mbuffer-20180625/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dp5nb52wnrgjyfd0b3n4wjjwvzdfywfn-mbuffer-20180625/bin
patching script interpreter paths in /nix/store/dp5nb52wnrgjyfd0b3n4wjjwvzdfywfn-mbuffer-20180625
checking for references to /build in /nix/store/dp5nb52wnrgjyfd0b3n4wjjwvzdfywfn-mbuffer-20180625...
/nix/store/dp5nb52wnrgjyfd0b3n4wjjwvzdfywfn-mbuffer-20180625
```
