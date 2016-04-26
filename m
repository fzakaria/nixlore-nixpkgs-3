From: "Arseniy Seroka" <ars.seroka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] qdigidoc: init at 3.12.0.1442
Date: Tue, 26 Apr 2016 21:56:29 +0000
Message-ID: <15016.patch.05f2f8fc2935@nixpkgs.nixlore.dev>
In-Reply-To: <15016@nixpkgs.nixlore.dev>
References: <15016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15016/commits/05f2f8fc29353ff41c6c58e67a573997435551d9
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/qdigidoc/certs.patch | 3309 ++++++++++++++++++++++
 pkgs/tools/security/qdigidoc/default.nix |   40 +
 pkgs/top-level/all-packages.nix          |    1 +
 3 files changed, 3350 insertions(+)
 create mode 100644 pkgs/tools/security/qdigidoc/certs.patch
 create mode 100644 pkgs/tools/security/qdigidoc/default.nix

[nixlore: this patch is 483559 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/security/qdigidoc/certs.patch b/pkgs/tools/security/qdigidoc/certs.patch
diff --git a/pkgs/tools/security/qdigidoc/default.nix b/pkgs/tools/security/qdigidoc/default.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/05f2f8fc29353ff41c6c58e67a573997435551d9.patch
