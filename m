From: "Tom Hunger" <tehunger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add all Jenkins plugins + allow using them in the Jenkins service.
Date: Mon, 01 Feb 2016 11:55:22 +0000
Message-ID: <12743.patch.b317865a2422@nixpkgs.nixlore.dev>
In-Reply-To: <12743@nixpkgs.nixlore.dev>
References: <12743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12743/commits/b317865a242249de0f6812fe33a513b01036add3
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../jenkins/default.nix                       |   27 +
 .../jenkins-plugins/default.nix               | 7747 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |    2 +
 3 files changed, 7776 insertions(+)
 create mode 100644 pkgs/development/tools/continuous-integration/jenkins-plugins/default.nix

[nixlore: this patch is 326530 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/modules/services/continuous-integration/jenkins/default.nix b/nixos/modules/services/continuous-integration/jenkins/default.nix
diff --git a/pkgs/development/tools/continuous-integration/jenkins-plugins/default.nix b/pkgs/development/tools/continuous-integration/jenkins-plugins/default.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/b317865a242249de0f6812fe33a513b01036add3.patch
