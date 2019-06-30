From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox-send: init at 3.0.12
Date: Sun, 30 Jun 2019 18:42:40 +0000
Message-ID: <63959.patch.0030710b276a@nixpkgs.nixlore.dev>
In-Reply-To: <63959@nixpkgs.nixlore.dev>
References: <63959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63959/commits/0030710b276a3a46412dd55a61b57350f746fec8
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../servers/web-apps/firefox-send/default.nix |    25 +
 .../servers/web-apps/firefox-send/generate.sh |    10 +
 .../firefox-send/node-packages-generated.nix  | 15927 ++++++++++++++++
 .../web-apps/firefox-send/node-packages.nix   |    17 +
 .../web-apps/firefox-send/package.json        |     3 +
 pkgs/top-level/all-packages.nix               |     2 +
 6 files changed, 15984 insertions(+)
 create mode 100644 pkgs/servers/web-apps/firefox-send/default.nix
 create mode 100755 pkgs/servers/web-apps/firefox-send/generate.sh
 create mode 100644 pkgs/servers/web-apps/firefox-send/node-packages-generated.nix
 create mode 100644 pkgs/servers/web-apps/firefox-send/node-packages.nix
 create mode 100644 pkgs/servers/web-apps/firefox-send/package.json

[nixlore: this patch is 605157 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/web-apps/firefox-send/default.nix b/pkgs/servers/web-apps/firefox-send/default.nix
diff --git a/pkgs/servers/web-apps/firefox-send/generate.sh b/pkgs/servers/web-apps/firefox-send/generate.sh
diff --git a/pkgs/servers/web-apps/firefox-send/node-packages-generated.nix b/pkgs/servers/web-apps/firefox-send/node-packages-generated.nix
diff --git a/pkgs/servers/web-apps/firefox-send/node-packages.nix b/pkgs/servers/web-apps/firefox-send/node-packages.nix
diff --git a/pkgs/servers/web-apps/firefox-send/package.json b/pkgs/servers/web-apps/firefox-send/package.json
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/0030710b276a3a46412dd55a61b57350f746fec8.patch
