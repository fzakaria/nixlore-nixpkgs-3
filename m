From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atom, atom-beta: 1.31.2 -> 1.32.0, 1.32.0-beta0 -> 1.33.0-beta0
Date: Wed, 24 Oct 2018 09:47:39 +0000
Message-ID: <48979.c432590121@nixpkgs.nixlore.dev>
In-Reply-To: <48979@nixpkgs.nixlore.dev>
References: <48979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48979#issuecomment-432590121
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48979&attempt_id=9b0a851f-0565-45e2-b4e4-63547ed4fab1)

Attempted: atom, atom-beta

Partial log (click to expand)
```
/nix/store/sap53dyqay1zljc3bcdcki6c9106fzzx-atom-beta-1.33.0-beta0/share/atom-beta/resources/app/apm/node_modules/open/vendor/xdg-open: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/sap53dyqay1zljc3bcdcki6c9106fzzx-atom-beta-1.33.0-beta0/share/atom-beta/resources/app/apm/node_modules/ajv/scripts/prepare-tests: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/sap53dyqay1zljc3bcdcki6c9106fzzx-atom-beta-1.33.0-beta0/share/atom-beta/resources/app/apm/node_modules/ajv/scripts/travis-gh-pages: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/sap53dyqay1zljc3bcdcki6c9106fzzx-atom-beta-1.33.0-beta0/bin/.atom-beta-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/sap53dyqay1zljc3bcdcki6c9106fzzx-atom-beta-1.33.0-beta0...
cannot find section .dynamic
file /nix/store/sap53dyqay1zljc3bcdcki6c9106fzzx-atom-beta-1.33.0-beta0/share/atom-beta/atom had a PT_GNU_STACK program header, converted
file /nix/store/sap53dyqay1zljc3bcdcki6c9106fzzx-atom-beta-1.33.0-beta0/share/atom-beta/resources/app/apm/bin/node had a PT_GNU_STACK program header, converted
/nix/store/y3g00hvsgbq18xs2ic8qhrkfsgvgfchh-atom-1.32.0
/nix/store/sap53dyqay1zljc3bcdcki6c9106fzzx-atom-beta-1.33.0-beta0
```
