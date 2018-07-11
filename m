From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joker: 0.9.3 -> 0.9.4
Date: Wed, 11 Jul 2018 09:46:28 +0000
Message-ID: <43334.c404110668@nixpkgs.nixlore.dev>
In-Reply-To: <43334@nixpkgs.nixlore.dev>
References: <43334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43334#issuecomment-404110668
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43334&attempt_id=73271779-755f-4d60-ac63-58a34d4f424e)

Attempted: joker

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/d22fqav58vx8k7szdw5xmfbxlwv34v7v-joker-0.9.4-bin/bin
patching script interpreter paths in /nix/store/d22fqav58vx8k7szdw5xmfbxlwv34v7v-joker-0.9.4-bin
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/9a0pcf27ahxp2y6r0limvby0dajg52gw-joker-0.9.4
/nix/store/9a0pcf27ahxp2y6r0limvby0dajg52gw-joker-0.9.4/share/go/src/github.com/candid82/joker/build-all.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/9a0pcf27ahxp2y6r0limvby0dajg52gw-joker-0.9.4/share/go/src/github.com/candid82/joker/flag-tests.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/9a0pcf27ahxp2y6r0limvby0dajg52gw-joker-0.9.4/share/go/src/github.com/candid82/joker/linter-tests.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/9a0pcf27ahxp2y6r0limvby0dajg52gw-joker-0.9.4/share/go/src/github.com/candid82/joker/run.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/9a0pcf27ahxp2y6r0limvby0dajg52gw-joker-0.9.4/share/go/src/github.com/candid82/joker/test-linter.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/d22fqav58vx8k7szdw5xmfbxlwv34v7v-joker-0.9.4-bin
```
