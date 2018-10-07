From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] abi-compliance-checker: init at 2.3
Date: Sun, 07 Oct 2018 20:24:20 +0000
Message-ID: <47408.c427684073@nixpkgs.nixlore.dev>
In-Reply-To: <47408@nixpkgs.nixlore.dev>
References: <47408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47408#issuecomment-427684073
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47408&attempt_id=1fb3dd2a-f515-445c-8804-2a6f45c5a7e0)

Attempted: abi-compliance-checker, abi-dumper, vtable-dumper

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/py0p11z7p62k343hs58x9dw4gl0zn97i-abi-compliance-checker-2.3
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/py0p11z7p62k343hs58x9dw4gl0zn97i-abi-compliance-checker-2.3/bin
patching script interpreter paths in /nix/store/py0p11z7p62k343hs58x9dw4gl0zn97i-abi-compliance-checker-2.3
/nix/store/py0p11z7p62k343hs58x9dw4gl0zn97i-abi-compliance-checker-2.3/bin/abi-compliance-checker: interpreter directive changed from "/usr/bin/perl" to "/nix/store/hjn5kq7yq18z31ajq7lfd6imjwz21lh6-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/py0p11z7p62k343hs58x9dw4gl0zn97i-abi-compliance-checker-2.3...
/nix/store/py0p11z7p62k343hs58x9dw4gl0zn97i-abi-compliance-checker-2.3
/nix/store/d6mxl698j6kxva1cl15405ka5qq45h0v-abi-dumper-1.1
/nix/store/fbii9jdx3rw8y08hanl3njnwqr46z0rc-vtable-dumper-1.2
```
