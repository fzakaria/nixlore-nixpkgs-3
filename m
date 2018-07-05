From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Darwin stdenv tweaks
Date: Thu, 05 Jul 2018 19:17:44 +0000
Message-ID: <43040.c402825788@nixpkgs.nixlore.dev>
In-Reply-To: <43040@nixpkgs.nixlore.dev>
References: <43040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43040#issuecomment-402825788
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43040&attempt_id=79963b28-84ed-462d-93b1-c5485dd8df40)

Attempted: darwin.security_tool, libuv

Partial log (click to expand)
```
cannot build derivation '/nix/store/c7n1fwjrpc7f173zq913kcn4z4q3njij-libsecurity_mds-osx-10.7.5.drv': 16 dependencies couldn't be built
cannot build derivation '/nix/store/q8yv10l39pfxiqchlmmir8q93hwivg8r-libsecurity_pkcs12-osx-10.7.5.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/liqh1ic9i5prp70n6q8n9i9dsfjdi87l-libsecurity_sd_cspdl-osx-10.7.5.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/cyrm315jn63ysij4gprlz1i8r3g8rsdx-libsecurity_keychain-osx-10.7.5.drv': 21 dependencies couldn't be built
cannot build derivation '/nix/store/3addwhbaqd87ywwc296jzyjbpm8d81dv-libsecurity_apple_cspdl-osx-10.7.5.drv': 16 dependencies couldn't be built
cannot build derivation '/nix/store/5lgljsfsk4gjfdmixfl4793ik0jp613f-libsecurity_apple_file_dl-osx-10.7.5.drv': 17 dependencies couldn't be built
cannot build derivation '/nix/store/f603mdaw1plr38gwdc09r092ny4sw3rc-libsecurity_apple_x509_cl-osx-10.7.5.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/ll52lglqa7x7f03hfg6iscca1zckslnv-libsecurity_apple_x509_tp-osx-10.7.5.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/7vpng93xm4w63wq9xr71is93q44mc1vz-SecurityTool-55115.drv': 31 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/7vpng93xm4w63wq9xr71is93q44mc1vz-SecurityTool-55115.drv', '/nix/store/chfpdisz4xj6glsqwzkk6fmnhhrj0ld1-libuv-1.21.0.drv' failed
```
