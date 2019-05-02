From: =?utf-8?q?Milan_P=C3=A4ssler?= <me@pbb.lc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mastodon: init at v2.8.0
Date: Thu, 02 May 2019 14:54:49 +0000
Message-ID: <60772.patch.0cb18ec1f38e@nixpkgs.nixlore.dev>
In-Reply-To: <60772@nixpkgs.nixlore.dev>
References: <60772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60772/commits/0cb18ec1f38e6cd371d2d877729734b50c06df5f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mastodon/default.nix        |    84 +
 pkgs/servers/mastodon/gemset.nix         |  2868 ++++++
 pkgs/servers/mastodon/mastodon-nix.patch |    50 +
 pkgs/servers/mastodon/yarn.nix           | 10365 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |     2 +
 5 files changed, 13369 insertions(+)
 create mode 100644 pkgs/servers/mastodon/default.nix
 create mode 100644 pkgs/servers/mastodon/gemset.nix
 create mode 100644 pkgs/servers/mastodon/mastodon-nix.patch
 create mode 100644 pkgs/servers/mastodon/yarn.nix

[nixlore: this patch is 491623 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/mastodon/default.nix b/pkgs/servers/mastodon/default.nix
diff --git a/pkgs/servers/mastodon/gemset.nix b/pkgs/servers/mastodon/gemset.nix
diff --git a/pkgs/servers/mastodon/mastodon-nix.patch b/pkgs/servers/mastodon/mastodon-nix.patch
diff --git a/pkgs/servers/mastodon/yarn.nix b/pkgs/servers/mastodon/yarn.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/0cb18ec1f38e6cd371d2d877729734b50c06df5f.patch
