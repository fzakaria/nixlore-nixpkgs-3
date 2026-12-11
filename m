From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gsd: replace with opengsd 1.24.3
Date: Fri, 11 Dec 2026 16:56:46 +0000
Message-ID: <581972.c7627940915@nixpkgs.nixlore.dev>
In-Reply-To: <581972@nixpkgs.nixlore.dev>
References: <581972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581972#issuecomment-7627940915
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211165646.LOzp9HawBmmXiItHNlpL2sxgIDe1pkGDITLJiUMt6Uc@z>

This run is invalid because GitHub returned a stale merge ref. The checkout was `e72420212b06`, whose PR parent was the previous head `df806a00fa04`. It did not build `28d6daed7098`, despite the generated report's commit field. A new run uses a verified revision snapshot and an explicit checkout of the current head.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 581972 --package opengsd`
Commit: `28d6daed7098faa9e03067217fc93288c5f94507`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- opengsd

Assisted-by: Codex (gpt-6.1-sol)
