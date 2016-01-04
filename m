From: "Michel Kuhlmann" <michel@kuhlmanns.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] r-modules: regenerate CRAN packages
Date: Mon, 04 Jan 2016 08:35:31 +0000
Message-ID: <12126.patch.4c3d76d3c8d6@nixpkgs.nixlore.dev>
In-Reply-To: <12126@nixpkgs.nixlore.dev>
References: <12126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12126/commits/4c3d76d3c8d642695e62ea4b150b1d79be3a7611
X-GitHub-Login: michelk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/cran-packages.nix | 1316 ++++++++++--------
 1 file changed, 761 insertions(+), 555 deletions(-)

[nixlore: this patch is 678511 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/4c3d76d3c8d642695e62ea4b150b1d79be3a7611.patch
