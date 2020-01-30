From: =?utf-8?q?Milan_P=C3=A4ssler?= <me@pbb.lc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/29] mastodon: init at 3.0.1
Date: Thu, 30 Jan 2020 05:17:20 +0000
Message-ID: <78810.patch.1b863b38f9db@nixpkgs.nixlore.dev>
In-Reply-To: <78810@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810/commits/1b863b38f9dbf6406bc4df903f2d1c20bb74f091
X-GitHub-Login: happy-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mastodon/default.nix          |    79 +
 pkgs/servers/mastodon/gemset.nix           |  2886 +++++
 pkgs/servers/mastodon/package.json         |   191 +
 pkgs/servers/mastodon/source-patched.nix   |    14 +
 pkgs/servers/mastodon/source-unpatched.nix |     9 +
 pkgs/servers/mastodon/update.sh            |    25 +
 pkgs/servers/mastodon/version.nix          |     1 +
 pkgs/servers/mastodon/yarn.nix             | 11701 +++++++++++++++++++
 pkgs/top-level/all-packages.nix            |     2 +
 9 files changed, 14908 insertions(+)
 create mode 100644 pkgs/servers/mastodon/default.nix
 create mode 100644 pkgs/servers/mastodon/gemset.nix
 create mode 100644 pkgs/servers/mastodon/package.json
 create mode 100644 pkgs/servers/mastodon/source-patched.nix
 create mode 100644 pkgs/servers/mastodon/source-unpatched.nix
 create mode 100755 pkgs/servers/mastodon/update.sh
 create mode 100644 pkgs/servers/mastodon/version.nix
 create mode 100644 pkgs/servers/mastodon/yarn.nix

[nixlore: this patch is 551237 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/mastodon/default.nix b/pkgs/servers/mastodon/default.nix
diff --git a/pkgs/servers/mastodon/gemset.nix b/pkgs/servers/mastodon/gemset.nix
diff --git a/pkgs/servers/mastodon/package.json b/pkgs/servers/mastodon/package.json
diff --git a/pkgs/servers/mastodon/source-patched.nix b/pkgs/servers/mastodon/source-patched.nix
diff --git a/pkgs/servers/mastodon/source-unpatched.nix b/pkgs/servers/mastodon/source-unpatched.nix
diff --git a/pkgs/servers/mastodon/update.sh b/pkgs/servers/mastodon/update.sh
diff --git a/pkgs/servers/mastodon/version.nix b/pkgs/servers/mastodon/version.nix
diff --git a/pkgs/servers/mastodon/yarn.nix b/pkgs/servers/mastodon/yarn.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/1b863b38f9dbf6406bc4df903f2d1c20bb74f091.patch
