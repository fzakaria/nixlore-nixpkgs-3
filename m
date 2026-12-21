From: "MarkusZoppelt" <MarkusZoppelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.11] yubikey-agent: 0.1.6 -> 0.2.0
Date: Mon, 21 Dec 2026 14:01:10 +0000
Message-ID: <605515.r6441593817@nixpkgs.nixlore.dev>
In-Reply-To: <605515@nixpkgs.nixlore.dev>
References: <605515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605515#pullrequestreview-6441593817
X-GitHub-Login: MarkusZoppelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 605515`
Commit: `b75929d6cb54fe6429e9c8ff96e97b5251e8275f`

---
### `x86_64-linux`

  ✅ 1 package built:

- yubikey-agent

---
### `aarch64-darwin`

  ✅ 1 package built:

- yubikey-agent

`internal/piv` is vendored piv-go under Apache-2.0, so `meta.license` should probably be `[ bsd3 asl20 ]`.

Review assisted by OpenCode 2 and Claude Opus 5.5.

Reviewed-by: MarkusZoppelt <MarkusZoppelt@users.noreply.github.com>
