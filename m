From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.webtorrent-cli: add node-gyp dependency, fixes build
Date: Thu, 04 Oct 2018 16:27:00 +0000
Message-ID: <47869.c427083366@nixpkgs.nixlore.dev>
In-Reply-To: <47869@nixpkgs.nixlore.dev>
References: <47869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47869#issuecomment-427083366
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47869&attempt_id=88461356-b674-49de-af9c-d7a4a99a54ad)

Attempted: nodePackages.webtorrent-cli

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p7z6hjsbjm8m7kb8s3vjn3xbcn7vx1nl-node-webtorrent-cli-1.12.3
shrinking /nix/store/p7z6hjsbjm8m7kb8s3vjn3xbcn7vx1nl-node-webtorrent-cli-1.12.3/lib/node_modules/webtorrent-cli/node_modules/utf-8-validate/prebuilds/linux-x64/node-napi.node
shrinking /nix/store/p7z6hjsbjm8m7kb8s3vjn3xbcn7vx1nl-node-webtorrent-cli-1.12.3/lib/node_modules/webtorrent-cli/node_modules/bufferutil/prebuilds/linux-x64/node-napi.node
patching script interpreter paths in /nix/store/p7z6hjsbjm8m7kb8s3vjn3xbcn7vx1nl-node-webtorrent-cli-1.12.3
/nix/store/p7z6hjsbjm8m7kb8s3vjn3xbcn7vx1nl-node-webtorrent-cli-1.12.3/lib/node_modules/webtorrent-cli/node_modules/protobufjs/bin/proto2js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/hshlb7ysskab4pa0vqabz50kv9mc1cjd-nodejs-8.11.4/bin/node"
/nix/store/p7z6hjsbjm8m7kb8s3vjn3xbcn7vx1nl-node-webtorrent-cli-1.12.3/lib/node_modules/webtorrent-cli/node_modules/protobufjs/bin/json2proto: interpreter directive changed from "/usr/bin/env node" to "/nix/store/hshlb7ysskab4pa0vqabz50kv9mc1cjd-nodejs-8.11.4/bin/node"
/nix/store/p7z6hjsbjm8m7kb8s3vjn3xbcn7vx1nl-node-webtorrent-cli-1.12.3/lib/node_modules/webtorrent-cli/node_modules/ecstatic/lib/ecstatic.js: interpreter directive changed from " /usr/bin/env node" to "/nix/store/hshlb7ysskab4pa0vqabz50kv9mc1cjd-nodejs-8.11.4/bin/node"
checking for references to /build in /nix/store/p7z6hjsbjm8m7kb8s3vjn3xbcn7vx1nl-node-webtorrent-cli-1.12.3...
/nix/store/p7z6hjsbjm8m7kb8s3vjn3xbcn7vx1nl-node-webtorrent-cli-1.12.3
```
