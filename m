From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add versions to packages missing it
Date: Fri, 25 May 2018 20:30:38 +0000
Message-ID: <41009.c392173644@nixpkgs.nixlore.dev>
In-Reply-To: <41009@nixpkgs.nixlore.dev>
References: <41009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41009#issuecomment-392173644
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41009&attempt_id=7a8216f8-755e-4f4f-afc9-02b4f51b4317)

Attempted: gimp, okteta, simgrid, yuicompressor

The following builds were skipped because they don't evaluate on x86_64-linux: atlassian-cli, renoise

Partial log (click to expand)
```
[ 79%] Building CXX object lib/Target/NVPTX/CMakeFiles/LLVMNVPTXCodeGen.dir/NVPTXInstrInfo.cpp.o
[ 79%] Building CXX object lib/Target/Hexagon/MCTargetDesc/CMakeFiles/LLVMHexagonDesc.dir/HexagonMCDuplexInfo.cpp.o
building of '/nix/store/fhq548zlccsdrp8ixlkvwdi99mml7gm5-rustc-1.25.0.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/01vaj7xai61zim83hm7dffyw11ssyi83-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6wz1nn5wfpdvyvc3l1dhynh4ln0ngncd-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/26wb0lhlp5jg48fwlilhm3y52yy2ashw-gegl-0.4.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vb03wv4ghxp7g1irn2sff3brcxzmmlza-imagemagick-6.9.9-34.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yqsx51fvnxw0kgvbcd3mra3ip27ybdih-libwmf-0.2.8.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/i9cl866zjdvlfaiash9vxw3w6d82c2s1-gimp-2.10.2.drv': 3 dependencies couldn't be built
error: build of '/nix/store/i9cl866zjdvlfaiash9vxw3w6d82c2s1-gimp-2.10.2.drv' failed
```
