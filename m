From: "ETCaton" <ETCaton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] isabelle: 2025-2 -> 2026
Date: Wed, 02 Dec 2026 23:59:08 +0000
Message-ID: <596822.c7362660950@nixpkgs.nixlore.dev>
In-Reply-To: <596822@nixpkgs.nixlore.dev>
References: <596822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596822#issuecomment-7362660950
X-GitHub-Login: ETCaton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202235908.4SOUzxsUkpbIcQO-sAypgQsptvhsUNOblGHqLD8D5OY@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 596822`
Commit: `4106b106ab8cc89f579ba96a7431ff43d309da22`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- isabelle-components.isabelle-linter
- isabelle
- tlaps

  ✅ 1 package built:

- verit

---
### `aarch64-linux`

  ❌ 3 packages failed to build:

- isabelle-components.isabelle-linter
- isabelle
- tlaps

  ✅ 1 package built:

- verit

---
### `aarch64-darwin`

  ✅ 4 packages built:

- isabelle
- isabelle-components.isabelle-linter
- tlaps
- verit

---

isabelle
<pre>Fontconfig error: Cannot load default config file: File not found
Session Pure/Pure
Session Misc/Tools
Session HOL/HOL (main)
Building Pure ...
Pure: theory Pure
Pure: theory ML_Bootstrap
Pure: theory Pure.Sessions
Pure: theory Pure 100% (1.896s cumulated time)
Pure: theory ML_Bootstrap 100% (0.017s cumulated time)
Pure: theory Pure.Sessions 100% (0.012s cumulated time)
Timing Pure (1 threads, 2.158s elapsed time, 0.702s cpu time, 0.010s GC time, factor 0.33)
Finished Pure (0:00:53 elapsed time, 0:00:18 cpu time, factor 0.35)
Building HOL ...
HOL: theory HOL.Try0
HOL: theory Tools.Code_Generator
HOL: theory HOL.Try0 100% (0.395s cumulated time)
HOL: theory HOL.HOL
HOL: theory Tools.Code_Generator 100% (8.607s cumulated time)
environment: line 1:   600 Killed                     &quot;$JAVA_HOME/bin/$PRG&quot; &quot;$@&quot;</pre>
