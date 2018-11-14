From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add "emulator" function to systems
Date: Wed, 14 Nov 2018 01:49:05 +0000
Message-ID: <50212.c438507372@nixpkgs.nixlore.dev>
In-Reply-To: <50212@nixpkgs.nixlore.dev>
References: <50212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50212#issuecomment-438507372
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50212&attempt_id=a91425b0-a823-4226-adba-d74e00249e84)

Attempted: pkgsCross.aarch64-multiplatform.talloc, pkgsCross.powernv.talloc, tests.cross.aarch64-multiplatform, tests.cross.mingwW64, tests.cross.musl64, tests.cross.fuloongminipc

The following builds were skipped because they don't evaluate on x86_64-linux: pkgsCross.mingwW64.talloc

Partial log (click to expand)
```
  ftmarshal.o git.o hglobalstream.o ifs.o itemmoniker.o marshal.o memlockbytes.o moniker.o ole2.o \
  ole2impl.o ole2stubs.o ole32_main.o oleobj.o oleproxy.o pointermoniker.o rpc.o stg_prop.o \
  stg_stream.o storage32.o stubmanager.o usrmarshal.o dlldata.o dcom_p.o irot_c.o ole32_objidl_p.o \
  ole32_oleidl_p.o ole32_unknwn_p.o ole32res.res dcom_r.res ole32_objidl_r.res ole32_oleidl_r.res \
  ole32_unknwn_r.res -loleaut32 ../../dlls/uuid/libuuid.a -ladvapi32 -luser32 -lgdi32 -lrpcrt4 \
  ../../libs/port/libwine_port.a -Wb,-doleaut32
building of '/nix/store/kagi726bcgrqc3c7sdj2bvxfi4187swc-wine64-3.0.3.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/6n4yyjlf04c1brl1n9h38855sdkw9g64-test-file-5.34-winlinks-x86_64-pc-mingw32.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wg3w2abhqsbsnsny5103r4pw0yrdwqvj-test-hello-2.10-x86_64-pc-mingw32.drv': 1 dependencies couldn't be built
error: build of '/nix/store/36wzhc6zm9f53i0mw54wvygy4jns8d8m-talloc-2.1.14-powerpc64le-unknown-linux-gnu.drv', '/nix/store/4wd2vzydhfwhbzi1f5hp3rjmch8ybh6c-test-file-5.34-x86_64-unknown-linux-musl.drv', '/nix/store/6n4yyjlf04c1brl1n9h38855sdkw9g64-test-file-5.34-winlinks-x86_64-pc-mingw32.drv', '/nix/store/fkgnnri1ggwnihpci3axiw2ajv8w4zpc-test-hello-2.10-x86_64-unknown-linux-musl.drv', '/nix/store/wg3w2abhqsbsnsny5103r4pw0yrdwqvj-test-hello-2.10-x86_64-pc-mingw32.drv', '/nix/store/xaikgi8j965klw2h8b0iwi4z20c2wawn-test-hello-2.10-mipsel-unknown-linux-gnu.drv', '/nix/store/y4fzq7hz35gm4nqkzlzh88c0ghingdz9-test-file-5.34-mipsel-unknown-linux-gnu.drv' failed
```
