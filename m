From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase: 2.0.0 -> 2.1.0
Date: Tue, 03 Jul 2018 08:30:31 +0000
Message-ID: <42731.c402056696@nixpkgs.nixlore.dev>
In-Reply-To: <42731@nixpkgs.nixlore.dev>
References: <42731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42731#issuecomment-402056696
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42731&attempt_id=351340bb-2e52-458a-b10e-212974198663)

Attempted: keybase

Partial log (click to expand)
```
/nix/store/pm4gwd1vm86n5pr2kzrgmp11jna8bd1k-keybase-2.1.0/share/go/src/github.com/keybase/client/go/test/run_tests.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/pm4gwd1vm86n5pr2kzrgmp11jna8bd1k-keybase-2.1.0/share/go/src/github.com/keybase/client/go/test/nuke_kbweb.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/pm4gwd1vm86n5pr2kzrgmp11jna8bd1k-keybase-2.1.0/share/go/src/github.com/keybase/client/go/test/check_or_start_kbweb.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/pm4gwd1vm86n5pr2kzrgmp11jna8bd1k-keybase-2.1.0/share/go/src/github.com/keybase/client/go/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/pm4gwd1vm86n5pr2kzrgmp11jna8bd1k-keybase-2.1.0/share/go/src/github.com/keybase/client/go/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/pm4gwd1vm86n5pr2kzrgmp11jna8bd1k-keybase-2.1.0/share/go/src/github.com/keybase/client/go/vendor/github.com/keybase/keybase-test-vectors/teamchains/compile.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/pm4gwd1vm86n5pr2kzrgmp11jna8bd1k-keybase-2.1.0/share/go/src/github.com/keybase/client/go/vendor/github.com/keybase/go-codec/codec/tests.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/pm4gwd1vm86n5pr2kzrgmp11jna8bd1k-keybase-2.1.0/share/go/src/github.com/keybase/client/go/vendor/github.com/keybase/go-codec/codec/prebuild.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/pm4gwd1vm86n5pr2kzrgmp11jna8bd1k-keybase-2.1.0...
/nix/store/abzc7vii4b8plzr9k5hp5yl082a9br2n-keybase-2.1.0-bin
```
