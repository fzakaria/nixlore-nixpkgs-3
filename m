From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildRustCrate: add heuristic to picking the right binary source files
Date: Sun, 09 Sep 2018 07:34:23 +0000
Message-ID: <46210.c419696840@nixpkgs.nixlore.dev>
In-Reply-To: <46210@nixpkgs.nixlore.dev>
References: <46210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46210#issuecomment-419696840
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46210&attempt_id=24ec5024-2704-4a95-811b-f41f4744fb96)

Attempted: buildRustCrateTests

Partial log (click to expand)
```
building '/nix/store/f9l11q5wnh6qc2ll4cy98fl4k2wzzyw8-run-buildRustCrate-libPath-test.drv'...
/nix/store/ha77fgmzaj73iwrqy71rsdn17fsv07h1-run-buildRustCrate-crateBinNoPath1-test
/nix/store/qxc8rnvblrzkcd4vsxxk2isanh7y82cn-run-buildRustCrate-crateBinNoPath2-test
/nix/store/l1ad4nd4mi3pgdskaz4d00vxhz0myrni-run-buildRustCrate-crateBinNoPath3-test
/nix/store/hwyfcf7pw7sliyfgz7yblhg4ma2pgaxv-run-buildRustCrate-crateBinNoPath4-test
/nix/store/n1j97y6jrhpx21h98hlms1gmkkz5mns8-run-buildRustCrate-crateBinWithPath-test
/nix/store/gi5lnamxg9qbqk7vsvqvlkipm2hdk2if-run-buildRustCrate-customLibName-test
/nix/store/yaqx2zlw0khzrj7lhphz0pld8gahids1-run-buildRustCrate-customLibNameAndLibPath-test
/nix/store/3cn34p41kpxf9h1fxl3hh8bkg19k0msk-run-buildRustCrate-libPath-test
/nix/store/w11w1b6r80kcw99nsh7c3qkpns6vakgz-run-buildRustCrate-srcLib-test
```
