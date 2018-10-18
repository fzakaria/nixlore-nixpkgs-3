From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xfitter: runtime fixes
Date: Thu, 18 Oct 2018 20:41:30 +0000
Message-ID: <48675.c431154954@nixpkgs.nixlore.dev>
In-Reply-To: <48675@nixpkgs.nixlore.dev>
References: <48675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48675#issuecomment-431154954
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48675&attempt_id=db5be0cb-11ba-40c1-baa0-28e781a5ee70)

Attempted: apfelgrid, qcdnum, root5, xfitter

Partial log (click to expand)
```
cannot build derivation '/nix/store/50frjbc552mn40nfcgy6588jaqadj55p-apple-framework-Carbon.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/8d0p9adx6y99fk1hm8y583cff378c06b-apple-framework-AudioUnit.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/37hdm9vrqjnsikdavzkx0rk3sfngsdsv-apple-framework-AudioToolbox.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/0qiqpkngnvz9lcqbjwjx64flw2insldk-apple-framework-AppKit.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/n6pg2kh8mnnc986r7p42f93gl1qnxbzx-apple-framework-Cocoa.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/47wjdkz71lbrcagmmlr5ik3zdj1pngj7-root-5.34.36.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/np1qr0vw2l5fccd72w8mlp8cydv7q4dw-applgrid-1.4.70.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/6pphvi4br8s1f4v97fdagwzghas8mx5a-apfelgrid-1.0.1.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/1sb53da7png6jc6ikwx3lhwxr1j3zdwh-xfitter-2.0.0.drv': 13 dependencies couldn't be built
error: build of '/nix/store/1sb53da7png6jc6ikwx3lhwxr1j3zdwh-xfitter-2.0.0.drv', '/nix/store/47wjdkz71lbrcagmmlr5ik3zdj1pngj7-root-5.34.36.drv', '/nix/store/6pphvi4br8s1f4v97fdagwzghas8mx5a-apfelgrid-1.0.1.drv', '/nix/store/d3gv26dggr21qyk7p5sjks091ppapz3v-QCDNUM-17-01-13.drv' failed
```
