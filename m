From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zeep: fix build
Date: Thu, 09 Aug 2018 22:08:18 +0000
Message-ID: <44843.c411913723@nixpkgs.nixlore.dev>
In-Reply-To: <44843@nixpkgs.nixlore.dev>
References: <44843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44843#issuecomment-411913723
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44843&attempt_id=a4ebcba4-d2b3-4354-b462-199a8b3b0fa4)

Attempted: python3Packages.zeep

Partial log (click to expand)
```
Installing collected packages: zeep
Successfully installed zeep-3.0.0
/tmp/nix-build-python3.6-zeep-3.0.0.drv-0/zeep-3.0.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n9pc5y01ihndc6s3z3qh9cymh2wyrzjg-python3.6-zeep-3.0.0
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n9pc5y01ihndc6s3z3qh9cymh2wyrzjg-python3.6-zeep-3.0.0/lib 
patching script interpreter paths in /nix/store/n9pc5y01ihndc6s3z3qh9cymh2wyrzjg-python3.6-zeep-3.0.0
checking for references to /tmp/nix-build-python3.6-zeep-3.0.0.drv-0 in /nix/store/n9pc5y01ihndc6s3z3qh9cymh2wyrzjg-python3.6-zeep-3.0.0...
/nix/store/n9pc5y01ihndc6s3z3qh9cymh2wyrzjg-python3.6-zeep-3.0.0
```
