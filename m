From: "B. Kelly" <bk@ancilla.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] airsonic: switch to building from source code rather than installing binary
Date: Tue, 21 Apr 2020 20:08:36 +0000
Message-ID: <85714.patch.ff244197b95b@nixpkgs.nixlore.dev>
In-Reply-To: <85714@nixpkgs.nixlore.dev>
References: <85714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85714/commits/ff244197b95b9c9b697cc9e87acc0d96e475ff09
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it possible to apply patches to it at build time.
---
 pkgs/servers/misc/airsonic/default.nix  |   54 +-
 pkgs/servers/misc/airsonic/mavenix.lock | 8001 +++++++++++++++++++++++
 pkgs/servers/misc/airsonic/mavenix.nix  |  279 +
 3 files changed, 8319 insertions(+), 15 deletions(-)
 create mode 100644 pkgs/servers/misc/airsonic/mavenix.lock
 create mode 100644 pkgs/servers/misc/airsonic/mavenix.nix

[nixlore: this patch is 326083 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/misc/airsonic/default.nix b/pkgs/servers/misc/airsonic/default.nix
diff --git a/pkgs/servers/misc/airsonic/mavenix.lock b/pkgs/servers/misc/airsonic/mavenix.lock
diff --git a/pkgs/servers/misc/airsonic/mavenix.nix b/pkgs/servers/misc/airsonic/mavenix.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/ff244197b95b9c9b697cc9e87acc0d96e475ff09.patch
