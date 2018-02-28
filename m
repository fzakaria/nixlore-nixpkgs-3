From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclap: 1.2.1 -> 1.2.2
Date: Wed, 28 Feb 2018 04:31:18 +0000
Message-ID: <36045.c369118312@nixpkgs.nixlore.dev>
In-Reply-To: <36045@nixpkgs.nixlore.dev>
References: <36045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36045#issuecomment-369118312
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36045&attempt_id=c51f8aca-e161-4fb7-af06-0670e327e4a8)

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/mkdir -p '/nix/store/x80wb3hhbcwb5nj5z272ilchf6w08k9a-tclap-1.2.2/lib/pkgconfig'
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 644 tclap.pc '/nix/store/x80wb3hhbcwb5nj5z272ilchf6w08k9a-tclap-1.2.2/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-tclap-1.2.2.drv-0/tclap-1.2.2'
make[1]: Leaving directory '/private/tmp/nix-build-tclap-1.2.2.drv-0/tclap-1.2.2'
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/x80wb3hhbcwb5nj5z272ilchf6w08k9a-tclap-1.2.2/lib
patching script interpreter paths in /nix/store/x80wb3hhbcwb5nj5z272ilchf6w08k9a-tclap-1.2.2
/nix/store/x80wb3hhbcwb5nj5z272ilchf6w08k9a-tclap-1.2.2
```
