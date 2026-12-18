From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] node-gyp: 13.1.0 -> 13.2.0
Date: Fri, 18 Dec 2026 17:34:53 +0000
Message-ID: <601054.r6415167565@nixpkgs.nixlore.dev>
In-Reply-To: <601054@nixpkgs.nixlore.dev>
References: <601054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601054#pullrequestreview-6415167565
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems like a safe bump: https://github.com/nodejs/node-gyp/compare/v13.1.0...v13.2.0

I don't have the compute to build everything too, but built this and one dependency and it looks fine:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 601054 --package immich --package node-gyp`
Commit: `a4f3d8697640378b54c3595a102b230caf66fd70`

---
### `x86_64-linux`

  ✅ 2 packages built:

- immich
- node-gyp

Reviewed-by: diogotcorreia <diogotcorreia@users.noreply.github.com>
