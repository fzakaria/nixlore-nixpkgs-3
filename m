From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildRustCrate: add heuristic to picking the right binary source files
Date: Sun, 09 Sep 2018 07:34:52 +0000
Message-ID: <46210.c419696879@nixpkgs.nixlore.dev>
In-Reply-To: <46210@nixpkgs.nixlore.dev>
References: <46210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46210#issuecomment-419696879
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46210&attempt_id=3329ab3d-44ce-4f0c-91ed-c33fea46c7cd)

Attempted: buildRustCrateTests

Partial log (click to expand)
```
executed my-binary4
/nix/store/ny90nfks58fgkh5y43h0jz53hnnrrcgn-run-buildRustCrate-crateBinNoPath1-test
/nix/store/m214lrghhmq1avp9y71cxa9iycx3zzcm-run-buildRustCrate-crateBinNoPath2-test
/nix/store/hd5nykwk68xfp1rc51k8fmvjpcam593c-run-buildRustCrate-crateBinNoPath3-test
/nix/store/mlijrmng87ip55v2w7wq3zcclj52yvm6-run-buildRustCrate-crateBinNoPath4-test
/nix/store/lj36r0nn45bs2ny3hcjz6rb9vq0nlj58-run-buildRustCrate-crateBinWithPath-test
/nix/store/n61zpjxmfgfcm0ij790b2ig28faxvv6v-run-buildRustCrate-customLibName-test
/nix/store/i5r60g0n2a7vrp2v29py9k5hbp8skv10-run-buildRustCrate-customLibNameAndLibPath-test
/nix/store/yzvsqcskkljini5bzfyxgg25dxslddjz-run-buildRustCrate-libPath-test
/nix/store/qvqbjm7hw7hkxsl2jjn02lqkck5yh4kq-run-buildRustCrate-srcLib-test
```
