From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joker: 0.8.7 -> 0.8.9
Date: Tue, 27 Feb 2018 05:05:40 +0000
Message-ID: <35741.c368748777@nixpkgs.nixlore.dev>
In-Reply-To: <35741@nixpkgs.nixlore.dev>
References: <35741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35741#issuecomment-368748777
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35741&attempt_id=f86731f5-0607-472c-8b8a-677bd60e07e5)

Partial log (click to expand)
```
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/gq8np15ylzwg051qh8dg5aj21rpm0zim-joker-0.8.9
/nix/store/gq8np15ylzwg051qh8dg5aj21rpm0zim-joker-0.8.9/share/go/src/github.com/candid82/joker/build-all.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/gq8np15ylzwg051qh8dg5aj21rpm0zim-joker-0.8.9/share/go/src/github.com/candid82/joker/flag-tests.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/gq8np15ylzwg051qh8dg5aj21rpm0zim-joker-0.8.9/share/go/src/github.com/candid82/joker/linter-tests.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/gq8np15ylzwg051qh8dg5aj21rpm0zim-joker-0.8.9/share/go/src/github.com/candid82/joker/run.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/gq8np15ylzwg051qh8dg5aj21rpm0zim-joker-0.8.9/share/go/src/github.com/candid82/joker/std/generate-std.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/gq8np15ylzwg051qh8dg5aj21rpm0zim-joker-0.8.9/share/go/src/github.com/candid82/joker/test-linter.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/gq8np15ylzwg051qh8dg5aj21rpm0zim-joker-0.8.9...
/nix/store/h4l90bxa9mgv8xsl1jz5g5k513i3sq5f-joker-0.8.9-bin
```
