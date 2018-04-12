From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncmpcpp: 0.8.1 -> 0.8.2
Date: Thu, 12 Apr 2018 12:26:36 +0000
Message-ID: <38841.c380787133@nixpkgs.nixlore.dev>
In-Reply-To: <38841@nixpkgs.nixlore.dev>
References: <38841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38841#issuecomment-380787133
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38841&attempt_id=a9e1f744-cf3c-41cb-8513-f8d3dd632335)

Attempted: ncmpcpp

Partial log (click to expand)
```
 /nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/mkdir -p '/nix/store/zlhhgyic8fqsdnr3762j5q91aa0cyr4b-ncmpcpp-0.8.2/share/doc/ncmpcpp'
 /nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c -m 644 AUTHORS NEWS COPYING '/nix/store/zlhhgyic8fqsdnr3762j5q91aa0cyr4b-ncmpcpp-0.8.2/share/doc/ncmpcpp'
make[2]: Leaving directory '/private/tmp/nix-build-ncmpcpp-0.8.2.drv-0/ncmpcpp-0.8.2'
make[1]: Leaving directory '/private/tmp/nix-build-ncmpcpp-0.8.2.drv-0/ncmpcpp-0.8.2'
post-installation fixup
gzipping man pages under /nix/store/zlhhgyic8fqsdnr3762j5q91aa0cyr4b-ncmpcpp-0.8.2/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/zlhhgyic8fqsdnr3762j5q91aa0cyr4b-ncmpcpp-0.8.2/bin
patching script interpreter paths in /nix/store/zlhhgyic8fqsdnr3762j5q91aa0cyr4b-ncmpcpp-0.8.2
/nix/store/zlhhgyic8fqsdnr3762j5q91aa0cyr4b-ncmpcpp-0.8.2
```
