From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cowsql: 1.15.9 -> 1.15.10
Date: Tue, 15 Dec 2026 19:00:06 +0000
Message-ID: <602903.c7746367503@nixpkgs.nixlore.dev>
In-Reply-To: <602903@nixpkgs.nixlore.dev>
References: <602903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602903#issuecomment-7746367503
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 602903 --additional-package incus.tests --additional-package incus-lts.tests`
Commit: `9986eb9a6d35d456b1fc26935c913570f5b708d3`

---
### `x86_64-linux`

  ❌ 5 packages failed to build:

- cowsql
- incus-lts
- incus
- incus-lts.tests
- incus.tests

---

cowsql
<pre>https://rustfs.junco.dev/cache-v6/4c2vij9gq1b9b2slrsv8j29q1d878f85.narinfo
https://cache.nixos.org/4c2vij9gq1b9b2slrsv8j29q1d878f85.narinfo
https://cache.nixos.org/ik5l346iay8iwy2jig678qrb9d0qvf6i.narinfo
https://cache.nixos.org/dxkyqn6a1xhgphm5lyivby8lw6rikjrh.narinfo
https://gradient.junco.dev/cache/gr1/4c2vij9gq1b9b2slrsv8j29q1d878f85.narinfo
https://cache.nixos.org/nar/11ycrh0azqjkbjskkgd2dcadk2gih8x1m9hxcp01jp384a92pipg.nar.zst
https://cache.nixos.org/nar/1prcpvbxyv409zb5cc8a6wz2554a6icbx0gzbx8aj3isnqk94mhz.nar.zst
https://gradient.junco.dev/cache/gr1/2bdm7i7670i4a96bk52n95v5f27cpdlj.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/4c2vij9gq1b9b2slrsv8j29q1d878f85-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
applying patch /nix/store/ik5l346iay8iwy2jig678qrb9d0qvf6i-7c4d73151969ead4f81077ae243d81396ce67988.patch
patching file src/server.c
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
2 out of 2 hunks ignored -- saving rejects to file src/server.c.rej</pre>
