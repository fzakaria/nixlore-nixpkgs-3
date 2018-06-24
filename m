From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin: 1.2.41 -> 1.2.50
Date: Sun, 24 Jun 2018 06:13:06 +0000
Message-ID: <42497.c399732304@nixpkgs.nixlore.dev>
In-Reply-To: <42497@nixpkgs.nixlore.dev>
References: <42497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42497#issuecomment-399732304
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42497&attempt_id=deb7cf31-98fd-419f-96ed-efe053681aa5)

Attempted: kotlin

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/iq053z07dgclb1grj918dmzh8yy4agfl-kotlin-1.2.50/lib  /nix/store/iq053z07dgclb1grj918dmzh8yy4agfl-kotlin-1.2.50/bin
patching script interpreter paths in /nix/store/iq053z07dgclb1grj918dmzh8yy4agfl-kotlin-1.2.50
/nix/store/iq053z07dgclb1grj918dmzh8yy4agfl-kotlin-1.2.50/bin/.kotlin-dce-js-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/iq053z07dgclb1grj918dmzh8yy4agfl-kotlin-1.2.50/bin/.kotlin-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/iq053z07dgclb1grj918dmzh8yy4agfl-kotlin-1.2.50/bin/.kotlinc-js-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/iq053z07dgclb1grj918dmzh8yy4agfl-kotlin-1.2.50/bin/.kotlinc-jvm-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/iq053z07dgclb1grj918dmzh8yy4agfl-kotlin-1.2.50/bin/.kotlinc-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/iq053z07dgclb1grj918dmzh8yy4agfl-kotlin-1.2.50
```
