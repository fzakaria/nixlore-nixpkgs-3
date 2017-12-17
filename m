From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joker: 0.8.6 -> 0.8.7
Date: Sun, 17 Dec 2017 04:23:34 +0000
Message-ID: <32748.r83989636@nixpkgs.nixlore.dev>
In-Reply-To: <32748@nixpkgs.nixlore.dev>
References: <32748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32748#pullrequestreview-83989636
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: aarch64-linux

```
shrinking RPATHs of ELF executables and libraries in /nix/store/zcj4b32b5sdn7vwj9y8dc8k9prdjplyd-joker-0.8.7
patching script interpreter paths in /nix/store/zcj4b32b5sdn7vwj9y8dc8k9prdjplyd-joker-0.8.7
/nix/store/zcj4b32b5sdn7vwj9y8dc8k9prdjplyd-joker-0.8.7/share/go/src/github.com/candid82/joker/test-linter.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/1zs9yh57pzsbrf2g51q1qzaxkrmnm7vk-bash-4.4-p12/bin/bash"
/nix/store/zcj4b32b5sdn7vwj9y8dc8k9prdjplyd-joker-0.8.7/share/go/src/github.com/candid82/joker/std/generate-std.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/1zs9yh57pzsbrf2g51q1qzaxkrmnm7vk-bash-4.4-p12/bin/bash"
/nix/store/zcj4b32b5sdn7vwj9y8dc8k9prdjplyd-joker-0.8.7/share/go/src/github.com/candid82/joker/run.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/1zs9yh57pzsbrf2g51q1qzaxkrmnm7vk-bash-4.4-p12/bin/bash"
/nix/store/zcj4b32b5sdn7vwj9y8dc8k9prdjplyd-joker-0.8.7/share/go/src/github.com/candid82/joker/linter-tests.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/1zs9yh57pzsbrf2g51q1qzaxkrmnm7vk-bash-4.4-p12/bin/bash"
/nix/store/zcj4b32b5sdn7vwj9y8dc8k9prdjplyd-joker-0.8.7/share/go/src/github.com/candid82/joker/flag-tests.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/1zs9yh57pzsbrf2g51q1qzaxkrmnm7vk-bash-4.4-p12/bin/bash"
/nix/store/zcj4b32b5sdn7vwj9y8dc8k9prdjplyd-joker-0.8.7/share/go/src/github.com/candid82/joker/build-all.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/1zs9yh57pzsbrf2g51q1qzaxkrmnm7vk-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/zcj4b32b5sdn7vwj9y8dc8k9prdjplyd-joker-0.8.7...
/nix/store/sjm4p5jxgfn1h31yha2zvcbkbcjy54qx-joker-0.8.7-bin
```
