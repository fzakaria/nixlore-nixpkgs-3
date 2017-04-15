From: "Brian Chan" <i@b123400.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghost: init at 0.11.9
Date: Sat, 15 Apr 2017 19:00:24 +0000
Message-ID: <24936.patch.9297ab563782@nixpkgs.nixlore.dev>
In-Reply-To: <24936@nixpkgs.nixlore.dev>
References: <24936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24936/commits/9297ab563782627d966fe162673de51789b2ba3f
X-GitHub-Login: b123400
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/ghost/configurable.nix  |    68 +
 pkgs/servers/web-apps/ghost/default.nix       |   107 +
 pkgs/servers/web-apps/ghost/node-packages.nix | 11163 ++++++++++++++++
 3 files changed, 11338 insertions(+)
 create mode 100644 pkgs/servers/web-apps/ghost/configurable.nix
 create mode 100644 pkgs/servers/web-apps/ghost/default.nix
 create mode 100644 pkgs/servers/web-apps/ghost/node-packages.nix

[nixlore: this patch is 357914 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/web-apps/ghost/configurable.nix b/pkgs/servers/web-apps/ghost/configurable.nix
diff --git a/pkgs/servers/web-apps/ghost/default.nix b/pkgs/servers/web-apps/ghost/default.nix
diff --git a/pkgs/servers/web-apps/ghost/node-packages.nix b/pkgs/servers/web-apps/ghost/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/9297ab563782627d966fe162673de51789b2ba3f.patch
