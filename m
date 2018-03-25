From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages_8_x.re-natal: init at 0.8.2
Date: Sun, 25 Mar 2018 09:40:20 +0000
Message-ID: <37701.c375957546@nixpkgs.nixlore.dev>
In-Reply-To: <37701@nixpkgs.nixlore.dev>
References: <37701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37701#issuecomment-375957546
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37701&attempt_id=b0dc9822-b409-4e85-8d23-03e414ca5b64)

Attempted: nodePackages_8_x.re-natal

Partial log (click to expand)
```
uglify-js@2.8.29 /nix/store/z5809jdfdsip6wjw5i3mlj68yhkyjysm-node-re-natal-0.8.2/lib/node_modules/re-natal/node_modules/uglify-js
source-map@0.5.7 /nix/store/z5809jdfdsip6wjw5i3mlj68yhkyjysm-node-re-natal-0.8.2/lib/node_modules/re-natal/node_modules/uglify-js/node_modules/source-map
removed 1 package in 3.857s
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z5809jdfdsip6wjw5i3mlj68yhkyjysm-node-re-natal-0.8.2
patching script interpreter paths in /nix/store/z5809jdfdsip6wjw5i3mlj68yhkyjysm-node-re-natal-0.8.2
/nix/store/z5809jdfdsip6wjw5i3mlj68yhkyjysm-node-re-natal-0.8.2/lib/node_modules/re-natal/node_modules/uglify-js/bin/uglifyjs: interpreter directive changed from " /usr/bin/env node" to "/nix/store/pid5prbhbx5qrcx0q2fwh5dw1xvjwj5k-nodejs-8.10.0/bin/node"
/nix/store/z5809jdfdsip6wjw5i3mlj68yhkyjysm-node-re-natal-0.8.2/lib/node_modules/re-natal/node_modules/atob/bin/atob.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/pid5prbhbx5qrcx0q2fwh5dw1xvjwj5k-nodejs-8.10.0/bin/node"
checking for references to /build in /nix/store/z5809jdfdsip6wjw5i3mlj68yhkyjysm-node-re-natal-0.8.2...
/nix/store/z5809jdfdsip6wjw5i3mlj68yhkyjysm-node-re-natal-0.8.2
```
