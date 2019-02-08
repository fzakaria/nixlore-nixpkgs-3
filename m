From: "Alex Branham" <alex.branham@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update R package set
Date: Fri, 08 Feb 2019 21:46:11 +0000
Message-ID: <55462.patch.6cc280cc96f0@nixpkgs.nixlore.dev>
In-Reply-To: <55462@nixpkgs.nixlore.dev>
References: <55462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55462/commits/6cc280cc96f01552d0e858a43e6770db7dd9d763
X-GitHub-Login: jabranham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/bioc-packages.nix |  868 +++----
 pkgs/development/r-modules/cran-packages.nix | 2402 +++++++++---------
 pkgs/development/r-modules/default.nix       |    6 -
 3 files changed, 1661 insertions(+), 1615 deletions(-)

[nixlore: this patch is 1706471 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/6cc280cc96f01552d0e858a43e6770db7dd9d763.patch
