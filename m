From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joker: 0.9.2 -> 0.9.3
Date: Wed, 06 Jun 2018 20:11:10 +0000
Message-ID: <41577.c395197908@nixpkgs.nixlore.dev>
In-Reply-To: <41577@nixpkgs.nixlore.dev>
References: <41577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41577#issuecomment-395197908
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41577&attempt_id=efa08902-eb20-4944-96d2-82aaab47a496)

Attempted: joker

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/7fs8zh35l31js5nmj3a9hm9pybwpf9v7-joker-0.9.3-bin/bin
patching script interpreter paths in /nix/store/7fs8zh35l31js5nmj3a9hm9pybwpf9v7-joker-0.9.3-bin
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/a428a1gs0652vd6s3fhv6ywwq5axc49x-joker-0.9.3
/nix/store/a428a1gs0652vd6s3fhv6ywwq5axc49x-joker-0.9.3/share/go/src/github.com/candid82/joker/build-all.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash"
/nix/store/a428a1gs0652vd6s3fhv6ywwq5axc49x-joker-0.9.3/share/go/src/github.com/candid82/joker/flag-tests.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash"
/nix/store/a428a1gs0652vd6s3fhv6ywwq5axc49x-joker-0.9.3/share/go/src/github.com/candid82/joker/linter-tests.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash"
/nix/store/a428a1gs0652vd6s3fhv6ywwq5axc49x-joker-0.9.3/share/go/src/github.com/candid82/joker/run.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash"
/nix/store/a428a1gs0652vd6s3fhv6ywwq5axc49x-joker-0.9.3/share/go/src/github.com/candid82/joker/test-linter.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash"
/nix/store/7fs8zh35l31js5nmj3a9hm9pybwpf9v7-joker-0.9.3-bin
```
