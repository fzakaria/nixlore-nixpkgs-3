From: "Thor A. Hopland" <thorhop@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Added some tests - and perl/Tk which is working now
Date: Mon, 09 Feb 2015 00:18:59 +0000
Message-ID: <6249.patch.9a9cd173d7e1@nixpkgs.nixlore.dev>
In-Reply-To: <6249@nixpkgs.nixlore.dev>
References: <6249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6249/commits/9a9cd173d7e121b86be68692455d839756e91251
X-GitHub-Login: thorhop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/default.nix         | 5573 +++++++++++++++++
 pkgs/applications/editors/slap/default.nix    | 5573 +++++++++++++++++
 .../networking/browsers/vivaldi/default.nix   |   53 +
 pkgs/top-level/all-packages.nix               |    2 +
 pkgs/top-level/perl-packages.nix              |   18 +
 5 files changed, 11219 insertions(+)
 create mode 100644 pkgs/applications/editors/default.nix
 create mode 100644 pkgs/applications/editors/slap/default.nix
 create mode 100644 pkgs/applications/networking/browsers/vivaldi/default.nix

[nixlore: this patch is 361179 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/default.nix b/pkgs/applications/editors/default.nix
diff --git a/pkgs/applications/editors/slap/default.nix b/pkgs/applications/editors/slap/default.nix
diff --git a/pkgs/applications/networking/browsers/vivaldi/default.nix b/pkgs/applications/networking/browsers/vivaldi/default.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/9a9cd173d7e121b86be68692455d839756e91251.patch
