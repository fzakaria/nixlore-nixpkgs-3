From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] epgstation: init at 1.7.4
Date: Mon, 29 Oct 2018 17:40:44 +0000
Message-ID: <49413.patch.b75887a4b1c3@nixpkgs.nixlore.dev>
In-Reply-To: <49413@nixpkgs.nixlore.dev>
References: <49413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49413/commits/b75887a4b1c35d3689888fe104066be204d2767b
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/video/epgstation/default.nix |   84 +
 .../video/epgstation/epgstation.1             |   52 +
 .../applications/video/epgstation/generate.sh |   28 +
 .../video/epgstation/package.json             |  101 +
 .../use-mysql-over-domain-socket.patch        |   17 +
 pkgs/development/node-packages/default.nix    |    8 +
 .../node-packages/node-packages.json          |    1 +
 .../node-packages/node-packages.nix           | 4768 ++++++++++++-----
 pkgs/top-level/all-packages.nix               |    2 +
 9 files changed, 3663 insertions(+), 1398 deletions(-)
 create mode 100644 pkgs/applications/video/epgstation/default.nix
 create mode 100644 pkgs/applications/video/epgstation/epgstation.1
 create mode 100755 pkgs/applications/video/epgstation/generate.sh
 create mode 100644 pkgs/applications/video/epgstation/package.json
 create mode 100644 pkgs/applications/video/epgstation/use-mysql-over-domain-socket.patch

[nixlore: this patch is 316152 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/video/epgstation/default.nix b/pkgs/applications/video/epgstation/default.nix
diff --git a/pkgs/applications/video/epgstation/epgstation.1 b/pkgs/applications/video/epgstation/epgstation.1
diff --git a/pkgs/applications/video/epgstation/generate.sh b/pkgs/applications/video/epgstation/generate.sh
diff --git a/pkgs/applications/video/epgstation/package.json b/pkgs/applications/video/epgstation/package.json
diff --git a/pkgs/applications/video/epgstation/use-mysql-over-domain-socket.patch b/pkgs/applications/video/epgstation/use-mysql-over-domain-socket.patch
diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/b75887a4b1c35d3689888fe104066be204d2767b.patch
