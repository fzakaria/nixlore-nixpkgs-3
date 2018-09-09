From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildRustCrate: add heuristic to picking the right binary source files
Date: Sun, 09 Sep 2018 07:34:59 +0000
Message-ID: <46210.c419696887@nixpkgs.nixlore.dev>
In-Reply-To: <46210@nixpkgs.nixlore.dev>
References: <46210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46210#issuecomment-419696887
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46210&attempt_id=762933e7-1bfd-4b40-969e-26084d9f4316)

Attempted: buildRustCrateTests

Partial log (click to expand)
```
executed my-binary4
/nix/store/dv6xnclmaa8xjynxb486qhrpf9yzw6qr-run-buildRustCrate-crateBinNoPath1-test
/nix/store/siypv08i2ylmak21zp0s1vavssqpgkxf-run-buildRustCrate-crateBinNoPath2-test
/nix/store/sdzklp20pv9s75bl3w0k5r4vzifzicx0-run-buildRustCrate-crateBinNoPath3-test
/nix/store/2ccd4srzkrjmnfxbmdq573m38sps5b3x-run-buildRustCrate-crateBinNoPath4-test
/nix/store/lk3sfc8bzp17lrapvpgl0aczx3n5cc8y-run-buildRustCrate-crateBinWithPath-test
/nix/store/j8shwvfsbiiyrp76lsv6q28cv0by0h89-run-buildRustCrate-customLibName-test
/nix/store/01d3wb4w8j49qlkvj5zcj4rrliwcv52h-run-buildRustCrate-customLibNameAndLibPath-test
/nix/store/ilx79fdlz1z8xirxjih5m9iy6x88gx92-run-buildRustCrate-libPath-test
/nix/store/d9as748r11k9x7gc2vrxrd383yhpy86p-run-buildRustCrate-srcLib-test
```
