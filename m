From: "Alexander Krupenkin" <mail@akru.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cargo-vendor: 0.1.13 -> 0.1.23
Date: Thu, 07 Mar 2019 11:24:09 +0000
Message-ID: <57017.patch.a4902a33bf3d@nixpkgs.nixlore.dev>
In-Reply-To: <57017@nixpkgs.nixlore.dev>
References: <57017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57017/commits/a4902a33bf3d8deb2713f51f281462ad3fee7790
X-GitHub-Login: akru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rust/cargo-vendor/cargo-vendor.nix        | 2170 +++------
 .../rust/cargo-vendor/default.nix             |    6 +-
 pkgs/build-support/rust/crates-io.nix         | 3943 +++++++++++++++++
 .../rust/default-crate-overrides.nix          |   10 +-
 4 files changed, 4639 insertions(+), 1490 deletions(-)

[nixlore: this patch is 287923 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/build-support/rust/cargo-vendor/cargo-vendor.nix b/pkgs/build-support/rust/cargo-vendor/cargo-vendor.nix
diff --git a/pkgs/build-support/rust/cargo-vendor/default.nix b/pkgs/build-support/rust/cargo-vendor/default.nix
diff --git a/pkgs/build-support/rust/crates-io.nix b/pkgs/build-support/rust/crates-io.nix
diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/a4902a33bf3d8deb2713f51f281462ad3fee7790.patch
