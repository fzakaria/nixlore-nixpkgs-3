From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gauge: 0.9.7 -> 1.0.0
Date: Fri, 06 Jul 2018 10:47:30 +0000
Message-ID: <43107.c402999501@nixpkgs.nixlore.dev>
In-Reply-To: <43107@nixpkgs.nixlore.dev>
References: <43107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43107#issuecomment-402999501
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43107&attempt_id=dc5db7b0-3efe-415b-a978-8cee98ec8f31)

Attempted: gauge

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/2542y63snva9gvs0z5vpab16nhwz2hqb-gauge-1.0.0
/nix/store/2542y63snva9gvs0z5vpab16nhwz2hqb-gauge-1.0.0/share/go/src/github.com/getgauge/gauge/build/mkdeb.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/2542y63snva9gvs0z5vpab16nhwz2hqb-gauge-1.0.0/share/go/src/github.com/getgauge/gauge/build/mkrpm.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/2542y63snva9gvs0z5vpab16nhwz2hqb-gauge-1.0.0/share/go/src/github.com/getgauge/gauge/build/package.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/2542y63snva9gvs0z5vpab16nhwz2hqb-gauge-1.0.0/share/go/src/github.com/getgauge/gauge/build/publish_nightly_to_bintray.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/2542y63snva9gvs0z5vpab16nhwz2hqb-gauge-1.0.0/share/go/src/github.com/getgauge/gauge/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/2542y63snva9gvs0z5vpab16nhwz2hqb-gauge-1.0.0/share/go/src/github.com/getgauge/gauge/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/2542y63snva9gvs0z5vpab16nhwz2hqb-gauge-1.0.0/share/go/src/github.com/getgauge/gauge/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/2542y63snva9gvs0z5vpab16nhwz2hqb-gauge-1.0.0/share/go/src/github.com/getgauge/gauge/vendor/google.golang.org/grpc/coverage.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/0z60adsx2x68zjh7gwkxlbcch211rq5i-gauge-1.0.0-bin
```
