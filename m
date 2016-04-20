From: "Eric Merritt" <eric@merritt.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] hex-packages: update to the latest version
Date: Wed, 20 Apr 2016 21:11:22 +0000
Message-ID: <14858.patch.f36be6edbfc0@nixpkgs.nixlore.dev>
In-Reply-To: <14858@nixpkgs.nixlore.dev>
References: <14858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14858/commits/f36be6edbfc0bfa8f203db0175b489a4e7553301
X-GitHub-Login: ericbmerritt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hex2nix has changed to accomodate elixir and erlang.mk. This includes
those changes along with updates from hex itself.
---
 pkgs/development/beam-modules/default.nix     |     2 +-
 .../development/beam-modules/hex-packages.nix | 53660 +++++-----------
 2 files changed, 16342 insertions(+), 37320 deletions(-)

[nixlore: this patch is 2259256 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/beam-modules/default.nix b/pkgs/development/beam-modules/default.nix
diff --git a/pkgs/development/beam-modules/hex-packages.nix b/pkgs/development/beam-modules/hex-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/f36be6edbfc0bfa8f203db0175b489a4e7553301.patch
