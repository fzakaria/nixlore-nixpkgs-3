From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update Monero for upcoming hard fork
Date: Sat, 13 Oct 2018 09:21:02 +0000
Message-ID: <48301.c429525298@nixpkgs.nixlore.dev>
In-Reply-To: <48301@nixpkgs.nixlore.dev>
References: <48301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48301#issuecomment-429525298
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48301&attempt_id=a3efa0cd-d64e-41aa-a5e9-8e8d1414dc58)

Attempted: monero-gui

Partial log (click to expand)
```
                   ^           ~~~~~~~~~~~
1 warning generated.
[ 86%] Linking CXX executable ../../bin/monero-blockchain-usage
clang-5.0: warning: argument unused during compilation: '-pie' [-Wunused-command-line-argument]
[ 86%] Built target blockchain_usage
Scanning dependencies of target blockchain_blackball
[ 86%] Building CXX object src/blockchain_utilities/CMakeFiles/blockchain_blackball.dir/blockchain_blackball.cpp.o
building of '/nix/store/nj7jch6hakvyn1kll4k6jbpgky6kslr4-monero-0.13.0.2.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/29v6mhvliwvhjh6pismwb2pjwsl6f5mg-monero-gui-0.12.3.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/29v6mhvliwvhjh6pismwb2pjwsl6f5mg-monero-gui-0.12.3.0.drv' failed
```
