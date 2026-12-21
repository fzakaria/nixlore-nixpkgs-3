From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mistral-vibe-desktop: init at 1.13.0
Date: Mon, 21 Dec 2026 14:47:42 +0000
Message-ID: <604527.c7916012024@nixpkgs.nixlore.dev>
In-Reply-To: <604527@nixpkgs.nixlore.dev>
References: <604527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604527#issuecomment-7916012024
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 604527`
Commit: `ca3b13421e6efa2a601add0f026bf5941cb7cc82`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- mistral-vibe-desktop

---

mistral-vibe-desktop
<pre>patchelf: cannot find section &#x27;.interp&#x27;. The input file is most likely statically linked
patchelf: cannot find section &#x27;.interp&#x27;. The input file is most likely statically linked
patchelf: cannot find section &#x27;.interp&#x27;. The input file is most likely statically linked
patchelf: cannot find section &#x27;.interp&#x27;. The input file is most likely statically linked
patchelf: cannot find section &#x27;.interp&#x27;. The input file is most likely statically linked
patchelf: cannot find section &#x27;.interp&#x27;. The input file is most likely statically linked
patchelf: cannot find section &#x27;.interp&#x27;. The input file is most likely statically linked
patchelf: cannot find section &#x27;.interp&#x27;. The input file is most likely statically linked
patchelf: cannot find section &#x27;.interp&#x27;. The input file is most likely statically linked
patchelf: cannot find section &#x27;.interp&#x27;. The input file is most likely statically linked

Builder called die: makeWrapper doesn&#x27;t understand the arg PATH
Backtrace:
199 makeShellWrapper /nix/store/nzamvinkiw6c6g7k1c9xvc0cljc2grq8-make-shell-wrapper-hook/nix-support/setup-hook
43 makeWrapper /nix/store/nzamvinkiw6c6g7k1c9xvc0cljc2grq8-make-shell-wrapper-hook/nix-support/setup-hook
1787 runPhase /nix/store/g0h36d9yyqhniv9g9h6wawb6ykgg88kr-stdenv-linux/setup
1825 genericBuild /nix/store/g0h36d9yyqhniv9g9h6wawb6ykgg88kr-stdenv-linux/setup
1 source /nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh
3 main /nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh
</pre>
