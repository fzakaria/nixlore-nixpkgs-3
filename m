From: "ETCaton" <ETCaton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zap: add darwin support
Date: Fri, 01 Jan 2027 06:21:44 +0000
Message-ID: <581227.c8274774615@nixpkgs.nixlore.dev>
In-Reply-To: <581227@nixpkgs.nixlore.dev>
References: <581227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581227#issuecomment-8274774615
X-GitHub-Login: ETCaton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 581227`
Commit: `149965f9019c04965f13c0987fb2b790d8c0fb8b`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- open-suite

  ✅ 1 package built:

- zap

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- open-suite

  ✅ 1 package built:

- zap

---
### `aarch64-darwin`

  ✅ 1 package built:

- zap

---

open-suite
<pre>Note: src/opensuite/core/FreezeWatch.java uses or overrides a deprecated API.
Note: Recompile with -Xlint:deprecation for details.
Note: src/opensuite/session/SessionPanel.java uses unchecked or unsafe operations.
Note: Recompile with -Xlint:unchecked for details.
/build/source/build /build/source
/build/source
buildPhase completed in 1 minutes 50 seconds
Running phase: installPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;installPhase&quot;}

Builder called die: Cannot wrap &#x27;/nix/store/9vyb90f6lgx61ccrld2gyqkjdwysx7r3-zap-2.17.0/bin/zap&#x27; because it is not an executable file
Backtrace:
9 assertExecutable /nix/store/wsrjppa03d98j2ikqbg33j0q100axcj1-make-shell-wrapper-hook/nix-support/setup-hook
50 makeShellWrapper /nix/store/wsrjppa03d98j2ikqbg33j0q100axcj1-make-shell-wrapper-hook/nix-support/setup-hook
43 makeWrapper /nix/store/wsrjppa03d98j2ikqbg33j0q100axcj1-make-shell-wrapper-hook/nix-support/setup-hook
1805 runPhase /nix/store/9vvp8fjajfjvsr57v3d3prhcpj53242y-stdenv-linux/setup
1825 genericBuild /nix/store/9vvp8fjajfjvsr57v3d3prhcpj53242y-stdenv-linux/setup
1 source /nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh
3 main /nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh
</pre>

---

open-suite
<pre>@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
Note: src/opensuite/core/FreezeWatch.java uses or overrides a deprecated API.
Note: Recompile with -Xlint:deprecation for details.
Note: src/opensuite/session/SessionPanel.java uses unchecked or unsafe operations.
Note: Recompile with -Xlint:unchecked for details.
/build/source/build /build/source
/build/source
Running phase: installPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;installPhase&quot;}

Builder called die: Cannot wrap &#x27;/nix/store/l5axwr2cqzpqn5dczwdnajmabg4vy806-zap-2.17.0/bin/zap&#x27; because it is not an executable file
Backtrace:
9 assertExecutable /nix/store/j03as9szdzknp5i247dwg7b3a1hp4kan-make-shell-wrapper-hook/nix-support/setup-hook
50 makeShellWrapper /nix/store/j03as9szdzknp5i247dwg7b3a1hp4kan-make-shell-wrapper-hook/nix-support/setup-hook
43 makeWrapper /nix/store/j03as9szdzknp5i247dwg7b3a1hp4kan-make-shell-wrapper-hook/nix-support/setup-hook
1805 runPhase /nix/store/z0l49smzl36ka6f1b8yb8zivr3bgjd4l-stdenv-linux/setup
1825 genericBuild /nix/store/z0l49smzl36ka6f1b8yb8zivr3bgjd4l-stdenv-linux/setup
1 source /nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh
3 main /nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh
</pre>
