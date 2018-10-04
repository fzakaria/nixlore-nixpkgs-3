From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.webtorrent-cli: add node-gyp dependency, fixes build
Date: Thu, 04 Oct 2018 16:26:00 +0000
Message-ID: <47869.c427083045@nixpkgs.nixlore.dev>
In-Reply-To: <47869@nixpkgs.nixlore.dev>
References: <47869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47869#issuecomment-427083045
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47869&attempt_id=b4e9e444-a055-405a-b265-707f5a4ba6c9)

Attempted: nodePackages.webtorrent-cli

Partial log (click to expand)
```
bufferutil@4.0.0 /nix/store/1cnvfg72yh404n055s36x0p264ri6ays-node-webtorrent-cli-1.12.3/lib/node_modules/webtorrent-cli/node_modules/bufferutil
node-gyp-build@3.4.0 /nix/store/1cnvfg72yh404n055s36x0p264ri6ays-node-webtorrent-cli-1.12.3/lib/node_modules/webtorrent-cli/node_modules/node-gyp-build
utf-8-validate@5.0.1 /nix/store/1cnvfg72yh404n055s36x0p264ri6ays-node-webtorrent-cli-1.12.3/lib/node_modules/webtorrent-cli/node_modules/utf-8-validate
up to date in 0.797s
post-installation fixup
patching script interpreter paths in /nix/store/1cnvfg72yh404n055s36x0p264ri6ays-node-webtorrent-cli-1.12.3
/nix/store/1cnvfg72yh404n055s36x0p264ri6ays-node-webtorrent-cli-1.12.3/lib/node_modules/webtorrent-cli/node_modules/ecstatic/lib/ecstatic.js: interpreter directive changed from " /usr/bin/env node" to "/nix/store/ghfhw6xza78bl7d340kipj06cazlircz-nodejs-8.11.4/bin/node"
/nix/store/1cnvfg72yh404n055s36x0p264ri6ays-node-webtorrent-cli-1.12.3/lib/node_modules/webtorrent-cli/node_modules/protobufjs/bin/json2proto: interpreter directive changed from "/usr/bin/env node" to "/nix/store/ghfhw6xza78bl7d340kipj06cazlircz-nodejs-8.11.4/bin/node"
/nix/store/1cnvfg72yh404n055s36x0p264ri6ays-node-webtorrent-cli-1.12.3/lib/node_modules/webtorrent-cli/node_modules/protobufjs/bin/proto2js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/ghfhw6xza78bl7d340kipj06cazlircz-nodejs-8.11.4/bin/node"
/nix/store/1cnvfg72yh404n055s36x0p264ri6ays-node-webtorrent-cli-1.12.3
```
