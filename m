From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] cargo-download: 0.1.1 -> 0.1.2
Date: Thu, 02 Feb 2017 00:58:38 +0000
Message-ID: <22357.patch.52ce7f49f9c4@nixpkgs.nixlore.dev>
In-Reply-To: <22357@nixpkgs.nixlore.dev>
References: <22357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22357/commits/52ce7f49f9c4678668463b2ff3b65eab981c854c
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cargo-download/Cargo.nix                  | 3805 +++---------
 .../cargo-download/crates-io.nix              | 5289 +++++++++++++++++
 .../cargo-download/default.nix                |    7 +-
 3 files changed, 5965 insertions(+), 3136 deletions(-)
 create mode 100644 pkgs/tools/package-management/cargo-download/crates-io.nix

[nixlore: this patch is 420907 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/package-management/cargo-download/Cargo.nix b/pkgs/tools/package-management/cargo-download/Cargo.nix
diff --git a/pkgs/tools/package-management/cargo-download/crates-io.nix b/pkgs/tools/package-management/cargo-download/crates-io.nix
diff --git a/pkgs/tools/package-management/cargo-download/default.nix b/pkgs/tools/package-management/cargo-download/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/52ce7f49f9c4678668463b2ff3b65eab981c854c.patch
