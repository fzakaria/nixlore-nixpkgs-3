From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arcanist: 0-unstable-2026-07-19 -> 2026.27, add fgaz to maintainers
Date: Tue, 22 Dec 2026 09:19:47 +0000
Message-ID: <605591.c7945120423@nixpkgs.nixlore.dev>
In-Reply-To: <605591@nixpkgs.nixlore.dev>
References: <605591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605591#issuecomment-7945120423
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 605591`
Commit: `8cc7f14f292a4e65bb2f7c2a748c4e43036cf601`

---
### `x86_64-linux`

  ✅ 1 package built:

- arcanist

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- arcanist

---

arcanist
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/9ljhq1wghyzmfvnk3xqvay6hy2qwrhsx-arcanist
source root is arcanist
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/zbpqjwq9nzdjvy7l3zdg8qb4z16gw9f2-dont-require-python3-in-path.patch
patching file src/workflow/ArcanistAnoidWorkflow.php
substituteStream() in derivation arcanist-2026.27: ERROR: pattern -minline-all-stringops doesn&#x27;t match anything in file &#x27;support/xhpast/Makefile&#x27;</pre>

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- arcanist

---

arcanist
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/9ljhq1wghyzmfvnk3xqvay6hy2qwrhsx-arcanist
source root is arcanist
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/zbpqjwq9nzdjvy7l3zdg8qb4z16gw9f2-dont-require-python3-in-path.patch
patching file src/workflow/ArcanistAnoidWorkflow.php
substituteStream() in derivation arcanist-2026.27: ERROR: pattern -minline-all-stringops doesn&#x27;t match anything in file &#x27;support/xhpast/Makefile&#x27;</pre>
