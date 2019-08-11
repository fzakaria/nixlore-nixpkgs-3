From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zlib: Add comments regarding static/shared linking
Date: Sun, 11 Aug 2019 18:50:51 +0000
Message-ID: <66486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66486
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main explanation was taken from commit:

    e999def1 zlib: clean up static/shared distincion

The `SHARED_MODE=1` bit was originally introduced in commit:

    0bfc84b0 Cross-compile zlib for Windows

###### Motivation

Spending hours to figure out why the zlib build behaves different from other builds, and how.

I don't claim the current approach is good, but at least now it's explained.

###### Things done

- [x] Comments-only change
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66486
base-commit: 208aad46916d97b5c2a094f630edb7e470254be8
