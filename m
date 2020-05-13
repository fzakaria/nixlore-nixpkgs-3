From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] podman, etc packages: fix/update inputs/tags
Date: Wed, 13 May 2020 12:58:12 +0000
Message-ID: <87739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87739
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Draft as I want to go over this again before it gets merged.~~

This adds/fixes/updates inputs and (inferred) build tags.

`libassuan` and `libgpgerror` are propagated by `gpgme`.

Add `libapparmor` and `libselinux` to most things.

Since `ostree` has been removed from `skopeo`, `libselinux` can be removed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/87739
base-commit: 5a0b071ff0454708efdfa86dfbedff75ed87b3dd
