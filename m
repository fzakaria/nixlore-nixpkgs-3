From: "Henry" <cryptix@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] talenet: init at 0.9.0-beta1.1
Date: Tue, 11 Sep 2018 12:51:18 +0000
Message-ID: <46521.patch.01722f424d5b@nixpkgs.nixlore.dev>
In-Reply-To: <46521@nixpkgs.nixlore.dev>
References: <46521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46521/commits/01722f424d5b2404c32ad0437aab686155ca7d25
X-GitHub-Login: cryptix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

updates #46062

depends on #45997
---
 .../networking/ssb/talenet/default.nix        |   81 +
 .../networking/ssb/talenet/node-env.nix       |  542 ++
 .../networking/ssb/talenet/node-packages.nix  | 6704 +++++++++++++++++
 .../ssb/talenet/node2nix-supplements.nix      |  868 +++
 .../ssb/talenet/node2nix-taleEnv.nix          |   29 +
 pkgs/top-level/all-packages.nix               |    2 +
 6 files changed, 8226 insertions(+)
 create mode 100644 pkgs/applications/networking/ssb/talenet/default.nix
 create mode 100644 pkgs/applications/networking/ssb/talenet/node-env.nix
 create mode 100644 pkgs/applications/networking/ssb/talenet/node-packages.nix
 create mode 100644 pkgs/applications/networking/ssb/talenet/node2nix-supplements.nix
 create mode 100644 pkgs/applications/networking/ssb/talenet/node2nix-taleEnv.nix

[nixlore: this patch is 292296 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/networking/ssb/talenet/default.nix b/pkgs/applications/networking/ssb/talenet/default.nix
diff --git a/pkgs/applications/networking/ssb/talenet/node-env.nix b/pkgs/applications/networking/ssb/talenet/node-env.nix
diff --git a/pkgs/applications/networking/ssb/talenet/node-packages.nix b/pkgs/applications/networking/ssb/talenet/node-packages.nix
diff --git a/pkgs/applications/networking/ssb/talenet/node2nix-supplements.nix b/pkgs/applications/networking/ssb/talenet/node2nix-supplements.nix
diff --git a/pkgs/applications/networking/ssb/talenet/node2nix-taleEnv.nix b/pkgs/applications/networking/ssb/talenet/node2nix-taleEnv.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/01722f424d5b2404c32ad0437aab686155ca7d25.patch
