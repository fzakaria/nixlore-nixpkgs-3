From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.webtorrent-cli: add node-gyp dependency, fixes build
Date: Thu, 04 Oct 2018 16:25:40 +0000
Message-ID: <47869.c427082940@nixpkgs.nixlore.dev>
In-Reply-To: <47869@nixpkgs.nixlore.dev>
References: <47869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47869#issuecomment-427082940
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47869&attempt_id=c328f39a-1a79-4ae7-adac-4df2d952a64d)

Attempted: nodePackages.webtorrent-cli

Partial log (click to expand)
```
wrong ELF type
shrinking /nix/store/fa06ygsabyb0fhfxdp9ls6fcsxx8lm79-node-webtorrent-cli-1.12.3/lib/node_modules/webtorrent-cli/node_modules/bufferutil/prebuilds/linux-x64/node-napi.node
patching script interpreter paths in /nix/store/fa06ygsabyb0fhfxdp9ls6fcsxx8lm79-node-webtorrent-cli-1.12.3
/nix/store/fa06ygsabyb0fhfxdp9ls6fcsxx8lm79-node-webtorrent-cli-1.12.3/lib/node_modules/webtorrent-cli/node_modules/protobufjs/bin/json2proto: interpreter directive changed from "/usr/bin/env node" to "/nix/store/2r6vcc5n711k1nx912hsxnkn24nydxjb-nodejs-8.11.4/bin/node"
/nix/store/fa06ygsabyb0fhfxdp9ls6fcsxx8lm79-node-webtorrent-cli-1.12.3/lib/node_modules/webtorrent-cli/node_modules/protobufjs/bin/proto2js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/2r6vcc5n711k1nx912hsxnkn24nydxjb-nodejs-8.11.4/bin/node"
/nix/store/fa06ygsabyb0fhfxdp9ls6fcsxx8lm79-node-webtorrent-cli-1.12.3/lib/node_modules/webtorrent-cli/node_modules/ecstatic/lib/ecstatic.js: interpreter directive changed from " /usr/bin/env node" to "/nix/store/2r6vcc5n711k1nx912hsxnkn24nydxjb-nodejs-8.11.4/bin/node"
checking for references to /build in /nix/store/fa06ygsabyb0fhfxdp9ls6fcsxx8lm79-node-webtorrent-cli-1.12.3...
wrong ELF type
wrong ELF type
/nix/store/fa06ygsabyb0fhfxdp9ls6fcsxx8lm79-node-webtorrent-cli-1.12.3
```
