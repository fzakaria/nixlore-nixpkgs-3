From: "MarkusZoppelt" <MarkusZoppelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] anomaly-hex: 3.4.0 -> 3.9.1
Date: Wed, 23 Dec 2026 22:34:51 +0000
Message-ID: <606667.r6487938601@nixpkgs.nixlore.dev>
In-Reply-To: <606667@nixpkgs.nixlore.dev>
References: <606667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606667#pullrequestreview-6487938601
X-GitHub-Login: MarkusZoppelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 606667`
Commit: `4ab6f7e88e4ae482248ea4fc66af0838884fc13a`

---
### `x86_64-linux`

  ✅ 1 package built:

- anomaly-hex

Smoke test on `x86_64-linux`: `hex --version` prints `hex 3.9.1`.

`package.nix` is identical to the version merged in #595970. Minor version update with no breaking changes listed in the release notes, so acceptable for the release branch.

Reviewed-by: MarkusZoppelt <MarkusZoppelt@users.noreply.github.com>
