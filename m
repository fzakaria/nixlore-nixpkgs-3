From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CodiMD: init at 1.2.0, add module & test
Date: Fri, 14 Sep 2018 16:52:52 +0000
Message-ID: <46655.c421419458@nixpkgs.nixlore.dev>
In-Reply-To: <46655@nixpkgs.nixlore.dev>
References: <46655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46655#issuecomment-421419458
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46655&attempt_id=97d253c9-95fb-491a-8f6a-08852e8d650c)

Attempted: codimd

Partial log (click to expand)
```
npm WARN schema-utils@0.4.5 requires a peer of webpack@^2.0.0 || ^3.0.0 || ^4.0.0 but none was installed.
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d87046kaw8jml63x9ngqrvs0pd6ms2qc-node-uglifyjs-webpack-plugin-1.2.7
patching script interpreter paths in /nix/store/d87046kaw8jml63x9ngqrvs0pd6ms2qc-node-uglifyjs-webpack-plugin-1.2.7
/nix/store/d87046kaw8jml63x9ngqrvs0pd6ms2qc-node-uglifyjs-webpack-plugin-1.2.7/lib/node_modules/uglifyjs-webpack-plugin/node_modules/uglify-es/bin/uglifyjs: interpreter directive changed from " /usr/bin/env node" to "/nix/store/4madjv9fh420frjsmimdbsgzxxq2xvx9-nodejs-6.14.4/bin/node"
checking for references to /build in /nix/store/d87046kaw8jml63x9ngqrvs0pd6ms2qc-node-uglifyjs-webpack-plugin-1.2.7...
building '/nix/store/1lxdkq6d2v8q0ab3bpgc36hahmyl3ni3-codimd-env.drv'...
created 315 symlinks in user environment
cannot build derivation '/nix/store/zzhl43b3hihkljmzk46j5q70x1m3mdi1-codimd-1.2.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/zzhl43b3hihkljmzk46j5q70x1m3mdi1-codimd-1.2.0.drv' failed
```
