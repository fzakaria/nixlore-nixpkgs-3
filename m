From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodePackages.jake init, nodePackages.madoko init
Date: Thu, 16 Aug 2018 00:35:46 +0000
Message-ID: <44879.c413383665@nixpkgs.nixlore.dev>
In-Reply-To: <44879@nixpkgs.nixlore.dev>
References: <44879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44879#issuecomment-413383665
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44879&attempt_id=aa8a0c63-6c0d-4375-8ae8-63643fab4cd2)

Attempted: nodePackages.jake, nodePackages.madoko

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/q6sgmfq3mafc8gcfl1b4hbl0h181cyfr-node-madoko-1.1.4
/nix/store/q6sgmfq3mafc8gcfl1b4hbl0h181cyfr-node-madoko-1.1.4/lib/node_modules/madoko/node_modules/requirejs/bin/r.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/fn158mclqsa936hiyknrip0f881vbpvh-nodejs-6.14.3/bin/node"
/nix/store/q6sgmfq3mafc8gcfl1b4hbl0h181cyfr-node-madoko-1.1.4/lib/node_modules/madoko/lib/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/fn158mclqsa936hiyknrip0f881vbpvh-nodejs-6.14.3/bin/node"
checking for references to /build in /nix/store/q6sgmfq3mafc8gcfl1b4hbl0h181cyfr-node-madoko-1.1.4...
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a8jyxa7xnhwydkbr5pa4z6i36sb5h7k2-node-jake-8.0.18
patching script interpreter paths in /nix/store/a8jyxa7xnhwydkbr5pa4z6i36sb5h7k2-node-jake-8.0.18
checking for references to /build in /nix/store/a8jyxa7xnhwydkbr5pa4z6i36sb5h7k2-node-jake-8.0.18...
/nix/store/a8jyxa7xnhwydkbr5pa4z6i36sb5h7k2-node-jake-8.0.18
/nix/store/q6sgmfq3mafc8gcfl1b4hbl0h181cyfr-node-madoko-1.1.4
```
