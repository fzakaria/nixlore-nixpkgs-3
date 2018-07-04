From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Darwin stdenv tweaks
Date: Wed, 04 Jul 2018 20:12:22 +0000
Message-ID: <43040.c402552679@nixpkgs.nixlore.dev>
In-Reply-To: <43040@nixpkgs.nixlore.dev>
References: <43040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43040#issuecomment-402552679
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43040&attempt_id=8ca1f9b4-cb3f-4ecd-9618-1d97543a4641)

Attempted: darwin.security_tool, libuv

Partial log (click to expand)
```
cannot build derivation '/nix/store/hhvr1x2ilm2i2j3q1pag88z3csm44v0z-libsecurity_mds-osx-10.7.5.drv': 16 dependencies couldn't be built
cannot build derivation '/nix/store/zyhyl20f67l3g062yb9xhkcypw7r2lkm-libsecurity_pkcs12-osx-10.7.5.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/ar3pmrxf6i0xd7pr0x1j96i0f06a76dd-libsecurity_sd_cspdl-osx-10.7.5.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/cgxcliwq2a7a4sa2cfis9d95fl692l17-libsecurity_keychain-osx-10.7.5.drv': 21 dependencies couldn't be built
cannot build derivation '/nix/store/zq2gag9xmz5vwd5jv7f4dirfhr56il2g-libsecurity_apple_cspdl-osx-10.7.5.drv': 16 dependencies couldn't be built
cannot build derivation '/nix/store/fv3ddr9zkkmwjq79b7s8w32ppjzjimg3-libsecurity_apple_file_dl-osx-10.7.5.drv': 17 dependencies couldn't be built
cannot build derivation '/nix/store/cbiciadgqn2xgiaa8jf54ldigar6ydcr-libsecurity_apple_x509_cl-osx-10.7.5.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/pb2n09s9syvcn9b9cs4qkdgxw6j49826-libsecurity_apple_x509_tp-osx-10.7.5.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/6a0kbf9xacm2m0cnhdpmvpv6dl978s8d-SecurityTool-55115.drv': 31 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/6a0kbf9xacm2m0cnhdpmvpv6dl978s8d-SecurityTool-55115.drv', '/nix/store/gwv6x24z9kz6g76gyrilv1cb05ml2pxm-libuv-1.21.0.drv' failed
```
