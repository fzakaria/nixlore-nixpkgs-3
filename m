From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgis: 2.4.3 -> 2.4.4
Date: Thu, 31 May 2018 00:40:46 +0000
Message-ID: <41278.c393364315@nixpkgs.nixlore.dev>
In-Reply-To: <41278@nixpkgs.nixlore.dev>
References: <41278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41278#issuecomment-393364315
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41278&attempt_id=0eff3796-b2ad-4e93-a802-5b8b20dede0f)

Attempted: postgis

Partial log (click to expand)
```
                 (filerec_t *file_rec,const void * buf,int32 bytes);
                                                       ^~~~~
                                                       int
/build/hdf-4.2.13/hdf/src/hdatainfo.h:62:15: error: unknown type name 'intn'
     HDFLIBAPI intn GRgetpalinfo(int32 gr_id, uintn pal_count, hdf_ddinfo_t *palinfo_array);
               ^~~~
building of '/nix/store/giarf539gkbdn52qpbwb10fqm3qcybxg-hdf-4.2.13.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/j28av2cfv7k1acqsccvncxzhsfncvzcw-gdal-2.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/s8c7lj5wblwjsp3pdacmyzycx5f60a9p-postgis-2.4.4.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/s8c7lj5wblwjsp3pdacmyzycx5f60a9p-postgis-2.4.4.drv' failed
```
