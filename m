From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] protontricks: 1.15.1 -> 1.15.2
Date: Tue, 22 Dec 2026 16:06:36 +0000
Message-ID: <606009.r6463642159@nixpkgs.nixlore.dev>
In-Reply-To: <606009@nixpkgs.nixlore.dev>
References: <606009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606009#pullrequestreview-6463642159
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> **Before merging, ensure that this backport is [acceptable for the release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).**

At the moment, [the “Changes acceptable for releases” section of `CONTRIBUTING.md` says:](https://github.com/NixOS/nixpkgs/blob/6e2cc217c3d4dd29d74407c1796f7fdaa7b2ac3d/CONTRIBUTING.md#changes-acceptable-for-releases)

> The release branches should generally only receive backwards-compatible changes, both for the Nix expressions and derivations.
> Here are some examples of changes that are okay to backport:
> - ✔️ New packages, modules and functions
> - ✔️ Security fixes
> - ✔️ Package version updates
>   - ✔️ Patch versions with fixes
>   - ✔️ Minor versions with new functionality, but no breaking changes

Looking at [the changelog for version 1.15.2 of Protontricks](https://github.com/Matoking/protontricks/blob/1.15.2/CHANGELOG.md#1152---2026-11-28), it looks like this release only adds a single bug fix. Therefore, this update is acceptable for backporting.

I tested out this pull request on NixOS, an Protontricks seemed to work fine.

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 606009`
Commit: `1be6ab17e9938480e80455438be13b47c3aa5236`

---
### `x86_64-linux`

  ✅ 1 package built:

- protontricks

Reviewed-by: Jayman2000 <Jayman2000@users.noreply.github.com>
