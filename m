From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] particl-core: init at 0.16.0.4
Date: Sun, 06 May 2018 19:25:05 +0000
Message-ID: <39999.c386906454@nixpkgs.nixlore.dev>
In-Reply-To: <39999@nixpkgs.nixlore.dev>
References: <39999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39999#issuecomment-386906454
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39999&attempt_id=a604c576-bff0-4189-85e4-f7da72ac6247)

Attempted: particl-core

Partial log (click to expand)
```
/nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/ar: `u' modifier ignored since `D' is the default (see `U')
make[3]: Leaving directory '/build/particl-core-0.16.0.4/src/secp256k1'
  CC       lz4/libparticl_smsg_a-lz4.o
  CC       xxhash/libparticl_smsg_a-xxhash.o
  CXX      smsg/libparticl_smsg_a-crypter.o
  CXX      smsg/libparticl_smsg_a-keystore.o
  CXX      smsg/libparticl_smsg_a-db.o
  CXX      smsg/libparticl_smsg_a-smessage.o
building of '/nix/store/jr4v6kgkv0q1hd96h4i9bap7sx7xrwr6-particl-core-0.16.0.4.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/jr4v6kgkv0q1hd96h4i9bap7sx7xrwr6-particl-core-0.16.0.4.drv' failed
```
