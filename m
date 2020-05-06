From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] podman: fix wrapper
Date: Wed, 06 May 2020 10:54:26 +0000
Message-ID: <87076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87076
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/jobset/nixpkgs/trunk/jobs-tab?filter=podman

The wrapper is failing on hydra, some of the changes from https://github.com/NixOS/nixpkgs/pull/86830 seem to have been lost when staging-next was merged.

cc @adisbladis

---
GitHub: https://github.com/NixOS/nixpkgs/pull/87076
base-commit: f00f6a73df42b373a09595c8f704bf02e32483c3
