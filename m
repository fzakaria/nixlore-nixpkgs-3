From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tnef: 1.4.15 -> 1.4.17
Date: Wed, 28 Feb 2018 04:48:35 +0000
Message-ID: <36060.c369120664@nixpkgs.nixlore.dev>
In-Reply-To: <36060@nixpkgs.nixlore.dev>
References: <36060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36060#issuecomment-369120664
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36060&attempt_id=7e02db44-01bf-4d0c-a833-57a99256ed69)

Partial log (click to expand)
```
make[2]: Entering directory '/private/tmp/nix-build-tnef-1.4.17.drv-0/source'
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-tnef-1.4.17.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-tnef-1.4.17.drv-0/source'
post-installation fixup
gzipping man pages under /nix/store/9w5a0nbmnhwcr5rlqc82005xy9qxxz2v-tnef-1.4.17/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9w5a0nbmnhwcr5rlqc82005xy9qxxz2v-tnef-1.4.17/bin
patching script interpreter paths in /nix/store/9w5a0nbmnhwcr5rlqc82005xy9qxxz2v-tnef-1.4.17
```
