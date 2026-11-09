From: "JuanQ" <87898162+juanqp07@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/19] nori: use shared Cargo vendor hash
Date: Mon, 09 Nov 2026 19:17:09 +0000
Message-ID: <585652.patch.7bafd37dddc6@nixpkgs.nixlore.dev>
In-Reply-To: <585652@nixpkgs.nixlore.dev>
References: <585652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585652/commits/7bafd37dddc63fab05eafff287440c7a09599c68
X-GitHub-Login: juanqp07
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nori-cli/Cargo.lock  | 11124 -------------------------
 pkgs/by-name/no/nori-cli/common.nix  |    22 -
 pkgs/by-name/no/nori-cli/package.nix |    31 +-
 pkgs/by-name/no/nori/Cargo.lock      | 11124 -------------------------
 pkgs/by-name/no/nori/common.nix      |    22 -
 pkgs/by-name/no/nori/package.nix     |    57 +-
 6 files changed, 71 insertions(+), 22309 deletions(-)
 delete mode 100644 pkgs/by-name/no/nori-cli/Cargo.lock
 delete mode 100644 pkgs/by-name/no/nori-cli/common.nix
 delete mode 100644 pkgs/by-name/no/nori/Cargo.lock
 delete mode 100644 pkgs/by-name/no/nori/common.nix

[nixlore: this patch is 557889 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/no/nori-cli/Cargo.lock b/pkgs/by-name/no/nori-cli/Cargo.lock
diff --git a/pkgs/by-name/no/nori-cli/common.nix b/pkgs/by-name/no/nori-cli/common.nix
diff --git a/pkgs/by-name/no/nori-cli/package.nix b/pkgs/by-name/no/nori-cli/package.nix
diff --git a/pkgs/by-name/no/nori/Cargo.lock b/pkgs/by-name/no/nori/Cargo.lock
diff --git a/pkgs/by-name/no/nori/common.nix b/pkgs/by-name/no/nori/common.nix
diff --git a/pkgs/by-name/no/nori/package.nix b/pkgs/by-name/no/nori/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/7bafd37dddc63fab05eafff287440c7a09599c68.patch
