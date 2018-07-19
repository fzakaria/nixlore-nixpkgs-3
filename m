From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atom: 1.28.1 -> 1.28.2
Date: Thu, 19 Jul 2018 01:08:37 +0000
Message-ID: <43794.c406121795@nixpkgs.nixlore.dev>
In-Reply-To: <43794@nixpkgs.nixlore.dev>
References: <43794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43794#issuecomment-406121795
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43794&attempt_id=e36f3cf3-76b0-4a50-aac6-c0ceeceff217)

Attempted: atom

Partial log (click to expand)
```
/nix/store/ki8gxq0ycsl3lv7017pxdfvb3zdbjlqz-atom-1.28.2/share/atom/resources/app/apm/node_modules/node-gyp/gyp/gyp: interpreter directive changed from "/bin/sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
/nix/store/ki8gxq0ycsl3lv7017pxdfvb3zdbjlqz-atom-1.28.2/share/atom/resources/app/apm/node_modules/open/vendor/xdg-open: interpreter directive changed from "/bin/sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
/nix/store/ki8gxq0ycsl3lv7017pxdfvb3zdbjlqz-atom-1.28.2/share/atom/resources/app/apm/node_modules/ajv/scripts/prepare-tests: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
/nix/store/ki8gxq0ycsl3lv7017pxdfvb3zdbjlqz-atom-1.28.2/share/atom/resources/app/apm/node_modules/ajv/scripts/travis-gh-pages: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/bash"
/nix/store/ki8gxq0ycsl3lv7017pxdfvb3zdbjlqz-atom-1.28.2/bin/.atom-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/ki8gxq0ycsl3lv7017pxdfvb3zdbjlqz-atom-1.28.2...
cannot find section .dynamic
file /nix/store/ki8gxq0ycsl3lv7017pxdfvb3zdbjlqz-atom-1.28.2/share/atom/atom had a PT_GNU_STACK program header, converted
file /nix/store/ki8gxq0ycsl3lv7017pxdfvb3zdbjlqz-atom-1.28.2/share/atom/resources/app/apm/bin/node had a PT_GNU_STACK program header, converted
/nix/store/ki8gxq0ycsl3lv7017pxdfvb3zdbjlqz-atom-1.28.2
```
