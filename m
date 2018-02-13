From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libyaml-cpp: 0.5.3 -> 0.6.1
Date: Tue, 13 Feb 2018 15:05:15 +0000
Message-ID: <34426.c365293813@nixpkgs.nixlore.dev>
In-Reply-To: <34426@nixpkgs.nixlore.dev>
References: <34426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34426#issuecomment-365293813
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34426&attempt_id=bab2acfd-00fd-443b-9bfd-f2433be27e07)

Partial log (click to expand)
```
shrinking /nix/store/pwvh5f5jimd55b5wkfqf728n81iv8df7-powerdns-4.0.5/lib/pdns/libgeoipbackend.so
shrinking /nix/store/pwvh5f5jimd55b5wkfqf728n81iv8df7-powerdns-4.0.5/lib/pdns/libgmysqlbackend.so
shrinking /nix/store/pwvh5f5jimd55b5wkfqf728n81iv8df7-powerdns-4.0.5/lib/pdns/libbindbackend.so
gzipping man pages under /nix/store/pwvh5f5jimd55b5wkfqf728n81iv8df7-powerdns-4.0.5/share/man/
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pwvh5f5jimd55b5wkfqf728n81iv8df7-powerdns-4.0.5/lib  /nix/store/pwvh5f5jimd55b5wkfqf728n81iv8df7-powerdns-4.0.5/bin  /nix/store/pwvh5f5jimd55b5wkfqf728n81iv8df7-powerdns-4.0.5/sbin
patching script interpreter paths in /nix/store/pwvh5f5jimd55b5wkfqf728n81iv8df7-powerdns-4.0.5
checking for references to /build in /nix/store/pwvh5f5jimd55b5wkfqf728n81iv8df7-powerdns-4.0.5...
moving /nix/store/pwvh5f5jimd55b5wkfqf728n81iv8df7-powerdns-4.0.5/sbin/* to /nix/store/pwvh5f5jimd55b5wkfqf728n81iv8df7-powerdns-4.0.5/bin
/nix/store/pwvh5f5jimd55b5wkfqf728n81iv8df7-powerdns-4.0.5
```
