From: "Michel Kuhlmann" <michel@kuhlmanns.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] r-modules: regenerate cran packages (2015-06-03T13:59:00+0100)
Date: Wed, 03 Jun 2015 12:31:50 +0000
Message-ID: <8154.patch.99660e191abc@nixpkgs.nixlore.dev>
In-Reply-To: <8154@nixpkgs.nixlore.dev>
References: <8154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8154/commits/99660e191abcb8d58e7adad477343b4eb944d578
X-GitHub-Login: michelk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/cran-packages.nix | 754 ++++++++++---------
 pkgs/development/r-modules/default.nix       |   6 +-
 2 files changed, 416 insertions(+), 344 deletions(-)

[nixlore: this patch is 429819 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/99660e191abcb8d58e7adad477343b4eb944d578.patch
