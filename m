From: "SRGOM" <SRGOM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update maintainer-list.nix
Date: Sun, 12 May 2019 06:58:41 +0000
Message-ID: <61345.patch.34b0d1b8f6a0@nixpkgs.nixlore.dev>
In-Reply-To: <61345@nixpkgs.nixlore.dev>
References: <61345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61345/commits/34b0d1b8f6a04416a880ad5485e9e47b617f39d7
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have submitted a package for approval (and plan on submitting a few more), hence adding myself.
---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index fdf5f7dedd51..b78462230edf 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5580,4 +5580,9 @@
     github = "tesq0";
     name = "Mikolaj Galkowski";
 	};
+  srgom = {
+    email = "srgom@users.noreply.github.com";
+    github = "srgom";
+    name = "SRGOM";
+  };
 }
