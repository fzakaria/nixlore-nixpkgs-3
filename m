From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (create-cycle-app): init at 4.0.0
Date: Tue, 03 Apr 2018 00:11:09 +0000
Message-ID: <38077.c378087063@nixpkgs.nixlore.dev>
In-Reply-To: <38077@nixpkgs.nixlore.dev>
References: <38077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38077#issuecomment-378087063
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38077&attempt_id=0735fe62-1da8-4319-8058-33e74803b212)

Attempted: nodePackages_8_x.create-cycle-app

Partial log (click to expand)
```
is-fullwidth-code-point@2.0.0 /nix/store/qngjpwj61dyzicv470fxwy51np2c5aia-node-create-cycle-app-4.0.0/lib/node_modules/create-cycle-app/node_modules/is-fullwidth-code-point
strip-ansi@4.0.0 /nix/store/qngjpwj61dyzicv470fxwy51np2c5aia-node-create-cycle-app-4.0.0/lib/node_modules/create-cycle-app/node_modules/inquirer/node_modules/strip-ansi
ansi-regex@3.0.0 /nix/store/qngjpwj61dyzicv470fxwy51np2c5aia-node-create-cycle-app-4.0.0/lib/node_modules/create-cycle-app/node_modules/inquirer/node_modules/ansi-regex
minimist@1.2.0 /nix/store/qngjpwj61dyzicv470fxwy51np2c5aia-node-create-cycle-app-4.0.0/lib/node_modules/create-cycle-app/node_modules/minimist
removed 3 packages in 2.167s
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qngjpwj61dyzicv470fxwy51np2c5aia-node-create-cycle-app-4.0.0
patching script interpreter paths in /nix/store/qngjpwj61dyzicv470fxwy51np2c5aia-node-create-cycle-app-4.0.0
checking for references to /build in /nix/store/qngjpwj61dyzicv470fxwy51np2c5aia-node-create-cycle-app-4.0.0...
/nix/store/qngjpwj61dyzicv470fxwy51np2c5aia-node-create-cycle-app-4.0.0
```
