From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlibm: 0.5.4 -> 0.5.5
Date: Fri, 09 Mar 2018 13:18:06 +0000
Message-ID: <36640.c371809613@nixpkgs.nixlore.dev>
In-Reply-To: <36640@nixpkgs.nixlore.dev>
References: <36640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36640#issuecomment-371809613
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36640&attempt_id=6c88c971-233a-433b-86a1-2bde53918451)

Partial log (click to expand)
```
cp -f -a include/*.h /nix/store/im5hsldagl6la2yf5s8rsnv2w57mb76m-openlibm-0.5.5/include/openlibm
cp -f -a src/*.h /nix/store/im5hsldagl6la2yf5s8rsnv2w57mb76m-openlibm-0.5.5/include/openlibm
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/im5hsldagl6la2yf5s8rsnv2w57mb76m-openlibm-0.5.5
shrinking /nix/store/im5hsldagl6la2yf5s8rsnv2w57mb76m-openlibm-0.5.5/lib/libopenlibm.so.2.4
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/im5hsldagl6la2yf5s8rsnv2w57mb76m-openlibm-0.5.5/lib 
patching script interpreter paths in /nix/store/im5hsldagl6la2yf5s8rsnv2w57mb76m-openlibm-0.5.5
checking for references to /tmp/nix-build-openlibm-0.5.5.drv-0 in /nix/store/im5hsldagl6la2yf5s8rsnv2w57mb76m-openlibm-0.5.5...
/nix/store/im5hsldagl6la2yf5s8rsnv2w57mb76m-openlibm-0.5.5
```
