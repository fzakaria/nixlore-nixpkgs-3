From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openspace: init at 0.11.1
Date: Mon, 23 Jul 2018 16:20:05 +0000
Message-ID: <42149.c407116237@nixpkgs.nixlore.dev>
In-Reply-To: <42149@nixpkgs.nixlore.dev>
References: <42149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42149#issuecomment-407116237
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42149&attempt_id=2afbf86d-de0c-4f27-9e8c-4cc7aa0a5231)

Attempted: openspace

Partial log (click to expand)
```
In file included from /build/hdf-4.2.14/hdf/src/hdf.h:155:0,
                 from /build/hdf-4.2.14/hdf/src/dfp.c:32:
/build/hdf-4.2.14/hdf/src/hdatainfo.h:29:5: error: unknown type name 'uint16'
     uint16 tag;
     ^~~~~~
/build/hdf-4.2.14/hdf/src/hproto.h:1957:18: error: unknown type name 'int32'; did you mean 'int'?
building of '/nix/store/ylhwahgicq098qg61lf0sncgsr59f32q-hdf-4.2.14.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/x9sd7zdk62b7kc04y4j98xfcgvy4qy49-gdal-2.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bkz7k7z7p7lsiygpnqw2cgiqvqr13128-openspace-0.11.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/bkz7k7z7p7lsiygpnqw2cgiqvqr13128-openspace-0.11.1.drv' failed
```
