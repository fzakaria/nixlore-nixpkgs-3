From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] udisks 2.1.6 -> 2.7.6
Date: Fri, 08 Jun 2018 22:45:21 +0000
Message-ID: <41723.c395912236@nixpkgs.nixlore.dev>
In-Reply-To: <41723@nixpkgs.nixlore.dev>
References: <41723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41723#issuecomment-395912236
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41723&attempt_id=729983d0-7c8d-405a-af27-34b4e5208311)

Attempted: libblockdev, libbytesize, libndctl, udisks2, volume_key

Partial log (click to expand)
```
checking for references to /build in /nix/store/58c494ihvh7rd153gj5q3f310yz8vkl2-udisks-2.7.6-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/008wmdqgmdwfwzfg4mcf4rcdh1id60i4-udisks-2.7.6-devdoc
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/008wmdqgmdwfwzfg4mcf4rcdh1id60i4-udisks-2.7.6-devdoc
checking for references to /build in /nix/store/008wmdqgmdwfwzfg4mcf4rcdh1id60i4-udisks-2.7.6-devdoc...
/nix/store/yp3d8r5rvvcz5nmdcl63gwd1q8mlc6lz-libblockdev-2.17
/nix/store/lanh5f1xgzk2i3kravs9s933w4d5nn1l-libbytesize-1.3
/nix/store/s22rnmiz605d5a0q77q9skzrglj2c51l-libndctl-60.3
/nix/store/b7ibh1ddxdyzc9ybzzxv2d08p18y8dc8-udisks-2.7.6
/nix/store/98w6i7y90f8inhg08243yz9a2p9797dl-volume_key-0.3.10
```
