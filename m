From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdds: 1.3.1 -> 1.4.1
Date: Thu, 30 Aug 2018 21:36:40 +0000
Message-ID: <45814.c417475012@nixpkgs.nixlore.dev>
In-Reply-To: <45814@nixpkgs.nixlore.dev>
References: <45814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45814#issuecomment-417475012
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45814&attempt_id=f63b9b48-93fa-4a91-b5b7-95014b6f4031)

Attempted: mdds

Partial log (click to expand)
```
 /nix/store/ck0x3a6c5g3764cdsrds5h4bgy0xmfyp-coreutils-8.29/bin/install -c -m 644 misc/mdds-1.4.pc '/nix/store/5mv5ndpyb3kxykiksx0zhkgd8m0253yw-mdds-1.4.1/share/pkgconfig'
make[2]: Leaving directory '/build/mdds-1.4.1'
make[1]: Leaving directory '/build/mdds-1.4.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5mv5ndpyb3kxykiksx0zhkgd8m0253yw-mdds-1.4.1
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5mv5ndpyb3kxykiksx0zhkgd8m0253yw-mdds-1.4.1/lib
patching script interpreter paths in /nix/store/5mv5ndpyb3kxykiksx0zhkgd8m0253yw-mdds-1.4.1
checking for references to /build in /nix/store/5mv5ndpyb3kxykiksx0zhkgd8m0253yw-mdds-1.4.1...
/nix/store/5mv5ndpyb3kxykiksx0zhkgd8m0253yw-mdds-1.4.1
```
