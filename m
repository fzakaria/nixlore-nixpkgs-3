From: "Alexander Krupenkin" <mail@akru.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/53] cargo-vendor: 0.1.13 -> 0.1.23
Date: Mon, 22 Apr 2019 17:10:17 +0000
Message-ID: <60031.patch.bdb91d37670b@nixpkgs.nixlore.dev>
In-Reply-To: <60031@nixpkgs.nixlore.dev>
References: <60031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60031/commits/bdb91d37670beb3c18f755eef01d5d0de6ef2481
X-GitHub-Login: c0bw3b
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

The whole patch: https://github.com/NixOS/nixpkgs/commit/bdb91d37670beb3c18f755eef01d5d0de6ef2481.patch
