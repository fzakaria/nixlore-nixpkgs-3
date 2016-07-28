From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Emacs package updates
Date: Thu, 28 Jul 2016 00:04:13 +0000
Message-ID: <17324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17324
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's nice to keep these packages relatively up to date, and an update was specifically requested in #17298.

I've actually been running with a subset of the packages from these changes for several weeks now, though I generally restrict myself to the melpa-stable versions.

This was generated with a version of emacs2nix that has stable versioning for melpa packages, so from here on out, we shouldn't see wholesale updates when those are regenerated.

In addition, a couple of overrides that no longer apply to stable packages (because the things they needed unstable versions for have been themselves upgrade) are removed.  These are both packages that I specifically use.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17324
base-commit: 2ef1c6bbbbd3d04f59f15384530af0009eb08167
