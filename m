From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obuild: 0.1.8 -> 0.1.10
Date: Tue, 21 Aug 2018 21:23:45 +0000
Message-ID: <45444.c414826415@nixpkgs.nixlore.dev>
In-Reply-To: <45444@nixpkgs.nixlore.dev>
References: <45444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45444#issuecomment-414826415
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45444&attempt_id=6f37072e-c77b-4546-a2e3-765db4599970)

Attempted: obuild

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z9w284hgxks1czgdkxzhh7sm2sb71382-obuild-0.1.10
shrinking /nix/store/z9w284hgxks1czgdkxzhh7sm2sb71382-obuild-0.1.10/bin/obuild
shrinking /nix/store/z9w284hgxks1czgdkxzhh7sm2sb71382-obuild-0.1.10/bin/obuild-from-oasis
shrinking /nix/store/z9w284hgxks1czgdkxzhh7sm2sb71382-obuild-0.1.10/bin/obuild-simple
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/z9w284hgxks1czgdkxzhh7sm2sb71382-obuild-0.1.10/bin
patching script interpreter paths in /nix/store/z9w284hgxks1czgdkxzhh7sm2sb71382-obuild-0.1.10
checking for references to /build in /nix/store/z9w284hgxks1czgdkxzhh7sm2sb71382-obuild-0.1.10...
/nix/store/z9w284hgxks1czgdkxzhh7sm2sb71382-obuild-0.1.10
```
