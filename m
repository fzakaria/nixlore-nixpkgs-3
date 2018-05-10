From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joker: 0.9.1 -> 0.9.2
Date: Thu, 10 May 2018 09:57:34 +0000
Message-ID: <40281.c388009391@nixpkgs.nixlore.dev>
In-Reply-To: <40281@nixpkgs.nixlore.dev>
References: <40281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40281#issuecomment-388009391
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40281&attempt_id=70bed5af-bbdb-45c6-bf5f-3cf5d48bb7f7)

Attempted: joker

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/dlqzjajpfxhp7bpgpq5rygixkz8y179a-joker-0.9.2-bin/bin
patching script interpreter paths in /nix/store/dlqzjajpfxhp7bpgpq5rygixkz8y179a-joker-0.9.2-bin
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/ja5ijkvjlgnsiw886zab03w4fcmmi6hj-joker-0.9.2
/nix/store/ja5ijkvjlgnsiw886zab03w4fcmmi6hj-joker-0.9.2/share/go/src/github.com/candid82/joker/build-all.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/ja5ijkvjlgnsiw886zab03w4fcmmi6hj-joker-0.9.2/share/go/src/github.com/candid82/joker/flag-tests.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/ja5ijkvjlgnsiw886zab03w4fcmmi6hj-joker-0.9.2/share/go/src/github.com/candid82/joker/linter-tests.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/ja5ijkvjlgnsiw886zab03w4fcmmi6hj-joker-0.9.2/share/go/src/github.com/candid82/joker/run.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/ja5ijkvjlgnsiw886zab03w4fcmmi6hj-joker-0.9.2/share/go/src/github.com/candid82/joker/test-linter.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/dlqzjajpfxhp7bpgpq5rygixkz8y179a-joker-0.9.2-bin
```
