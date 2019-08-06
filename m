From: "Alex Branham" <alex.branham@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] R: Update CRAN and bioconductor packages
Date: Tue, 06 Aug 2019 13:51:46 +0000
Message-ID: <66204.patch.eab786451f6a@nixpkgs.nixlore.dev>
In-Reply-To: <66204@nixpkgs.nixlore.dev>
References: <66204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66204/commits/eab786451f6a5f6af445dc2751f3fbeb820d3624
X-GitHub-Login: jabranham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/bioc-packages.nix |    2 +-
 pkgs/development/r-modules/cran-packages.nix | 1890 ++++++++++--------
 2 files changed, 1054 insertions(+), 838 deletions(-)

[nixlore: this patch is 1134143 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/eab786451f6a5f6af445dc2751f3fbeb820d3624.patch
