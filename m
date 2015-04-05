From: "codyopel" <codyopel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v4l-util: refactor & 1.0.0 -> 1.6.2 (libv4l) + added missing dependencies (alsa, libXll & qt5) + added fixes to make sure unnecessary features are disabled for libv4l
Date: Sun, 05 Apr 2015 07:26:30 +0000
Message-ID: <7175.patch.212f6ad2a7a1@nixpkgs.nixlore.dev>
In-Reply-To: <7175@nixpkgs.nixlore.dev>
References: <7175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7175/commits/212f6ad2a7a14f34329d96a8b33020dfe8f73749
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 etq                                          | 474185 ++++++++++++++++
 pkgs/os-specific/linux/v4l-utils/default.nix |     50 +-
 pkgs/top-level/all-packages.nix              |      7 +-
 3 files changed, 474227 insertions(+), 15 deletions(-)
 create mode 100644 etq

[nixlore: this patch is 15567261 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/etq b/etq
diff --git a/pkgs/os-specific/linux/v4l-utils/default.nix b/pkgs/os-specific/linux/v4l-utils/default.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/212f6ad2a7a14f34329d96a8b33020dfe8f73749.patch
