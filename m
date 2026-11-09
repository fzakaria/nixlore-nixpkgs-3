From: "JuanQ" <87898162+juanqp07@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/21] nori-cli: keep Cargo.lock within package directory
Date: Mon, 09 Nov 2026 19:17:11 +0000
Message-ID: <585652.patch.0bece11ae5eb@nixpkgs.nixlore.dev>
In-Reply-To: <585652@nixpkgs.nixlore.dev>
References: <585652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585652/commits/0bece11ae5eb2716b5a1cf15800a7bcf5cd7b7b0
X-GitHub-Login: juanqp07
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nori-cli/Cargo.lock  | 11124 +++++++++++++++++++++++++
 pkgs/by-name/no/nori-cli/package.nix |     4 +-
 2 files changed, 11126 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/no/nori-cli/Cargo.lock

[nixlore: this patch is 276027 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/no/nori-cli/Cargo.lock b/pkgs/by-name/no/nori-cli/Cargo.lock
diff --git a/pkgs/by-name/no/nori-cli/package.nix b/pkgs/by-name/no/nori-cli/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/0bece11ae5eb2716b5a1cf15800a7bcf5cd7b7b0.patch
