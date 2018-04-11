From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liquibase: 3.5.5 -> 3.6.0
Date: Wed, 11 Apr 2018 00:08:30 +0000
Message-ID: <38710.c380285562@nixpkgs.nixlore.dev>
In-Reply-To: <38710@nixpkgs.nixlore.dev>
References: <38710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38710#issuecomment-380285562
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38710&attempt_id=3c9d674a-81f1-43e3-98c7-8fa5e37f6408)

Attempted: liquibase

Partial log (click to expand)
```
cannot build derivation '/nix/store/by9y7a223z5h9jzzf0c5bvcapv64wclv-pkg-config-0.29.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/g4afb6cj74h1vf2lqqbsmw1y3prc1cxf-freetype-2.7.1.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/kmmsmmchkb71kvnajlx7qvsm8c4rpcdg-libssh2-1.8.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/1j4agb9v3ip2dll3xzii77qgf0058v1v-mysql-connector-java-5.1.46.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/kfm1fc118va0gx7r547kjm48rcw7pkvv-nghttp2-1.24.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/wpgpzki7mfwnjx298416p51p89395mwy-curl-7.58.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/9kv22svnfkycaxvivdyb3d3y0d80aqy3-zulu1.8.0_121-8.20.0.5.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/mabl8q209fqk2v54v0a1v1gg84i32dnp-liquibase-3.6.0-bin.tar.gz.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/0fc2vhyy8nxcicz55dspdvd4gbqa0ih6-liquibase-3.6.0.drv': 6 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/0fc2vhyy8nxcicz55dspdvd4gbqa0ih6-liquibase-3.6.0.drv' failed
```
