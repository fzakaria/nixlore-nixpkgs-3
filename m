From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npc: 1.0.2 -> 1.0.3
Date: Mon, 28 Dec 2026 19:19:04 +0000
Message-ID: <608613.r6535274560@nixpkgs.nixlore.dev>
In-Reply-To: <608613@nixpkgs.nixlore.dev>
References: <608613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608613#pullrequestreview-6535274560
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@NixOS/nixpkgs-merge-bot merge
```
❯ nix run nixpkgs/dfc5bb5cc13594152feb995676e49eadb44b60d8#npc -- status
current local time is 2026-12-28 14:17:48 -0500
last fetched cache at 2026-12-28 14:17:30 -0500

master                2026-12-28 14:05:33 -0500
nixpkgs-unstable      2026-12-26 00:38:13 -0500
nixos-unstable-small  2026-12-28 02:09:21 -0500
nixos-unstable        2026-12-26 02:53:29 -0500
nixpkgs-26.11         2026-12-27 07:42:19 -0500
nixos-26.11-small     2026-12-27 23:45:53 -0500
nixos-26.11           2026-12-27 23:45:53 -0500
nixpkgs-26.05-darwin  2026-12-27 01:20:16 -0500
nixos-26.05-small     2026-12-28 03:59:55 -0500
nixos-26.05           2026-12-27 01:20:16 -0500

❯ nix run nixpkgs/dfc5bb5cc13594152feb995676e49eadb44b60d8#npc -- --version
npc 1.0.3
```
## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 9f1dfc6d38d37fd6a3968aae1247cb414a0acf38 → dfc5bb5cc13594152feb995676e49eadb44b60d8
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base 9f1dfc6d38d37fd6a3968aae1247cb414a0acf38 --head a84ff6f06225dee73380d3141f4eb946d92c08b7 --patch a84ff6f06225dee73380d3141f4eb946d92c08b7...dfc5bb5cc13594152feb995676e49eadb44b60d8
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 1 package
- `npc`

### `aarch64-linux`

✅ → ✅ · 1 package
- `npc`

### `aarch64-darwin`

✅ → ✅ · 1 package
- `npc`

Reviewed-by: samestep <samestep@users.noreply.github.com>
