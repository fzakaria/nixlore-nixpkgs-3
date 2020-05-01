From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] podman: use $out instead of $bin with buildGoPackage
Date: Fri, 01 May 2020 08:39:34 +0000
Message-ID: <86445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86445
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reapplies the podman changes https://github.com/NixOS/nixpkgs/commit/c59c4e358989ce49afd177e6899549fbb8f8bf7f#diff-25d004fa5a2ccb61035e5dd01da42798L7.

Also update the podman-wrapper which was added after https://github.com/NixOS/nixpkgs/pull/85535 was merged to staging.

cc @adisbladis @FRidh @Mic92

---
GitHub: https://github.com/NixOS/nixpkgs/pull/86445
base-commit: 00bbfccecf90f21b873d90bfeb3b81d7de79cf80
