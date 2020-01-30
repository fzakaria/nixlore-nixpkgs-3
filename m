From: "Happy River" <happyriver93@runbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/29] mastodon: mastodon: 3.1.2 -> 3.2.0
Date: Thu, 30 Jan 2020 05:17:46 +0000
Message-ID: <78810.patch.973b37aba190@nixpkgs.nixlore.dev>
In-Reply-To: <78810@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810/commits/973b37aba1907b920e031a8b81109c360d99172e
X-GitHub-Login: happy-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mastodon/gemset.nix        |  652 +--
 pkgs/servers/mastodon/package.json      |  106 +-
 pkgs/servers/mastodon/resolutions.patch |   67 +
 pkgs/servers/mastodon/source.nix        |   19 +-
 pkgs/servers/mastodon/update.sh         |   16 +-
 pkgs/servers/mastodon/version.nix       |    2 +-
 pkgs/servers/mastodon/version.patch     |   14 +-
 pkgs/servers/mastodon/yarn.nix          | 5560 ++++++++++++-----------
 8 files changed, 3427 insertions(+), 3009 deletions(-)
 create mode 100644 pkgs/servers/mastodon/resolutions.patch

[nixlore: this patch is 455908 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/mastodon/gemset.nix b/pkgs/servers/mastodon/gemset.nix
diff --git a/pkgs/servers/mastodon/package.json b/pkgs/servers/mastodon/package.json
diff --git a/pkgs/servers/mastodon/resolutions.patch b/pkgs/servers/mastodon/resolutions.patch
diff --git a/pkgs/servers/mastodon/source.nix b/pkgs/servers/mastodon/source.nix
diff --git a/pkgs/servers/mastodon/update.sh b/pkgs/servers/mastodon/update.sh
diff --git a/pkgs/servers/mastodon/version.nix b/pkgs/servers/mastodon/version.nix
diff --git a/pkgs/servers/mastodon/version.patch b/pkgs/servers/mastodon/version.patch
diff --git a/pkgs/servers/mastodon/yarn.nix b/pkgs/servers/mastodon/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/973b37aba1907b920e031a8b81109c360d99172e.patch
