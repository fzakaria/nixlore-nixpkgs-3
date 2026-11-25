From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] golem: add bachp as maintainer
Date: Wed, 25 Nov 2026 20:42:12 +0000
Message-ID: <593270.patch.86e62343e7bd@nixpkgs.nixlore.dev>
In-Reply-To: <593270@nixpkgs.nixlore.dev>
References: <593270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593270/commits/86e62343e7bd1066f71ba7aeeb1c60d3f0c08675
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261125204212.mebWQqub50Rvq15ppcMoM31nznUGUkijEndF9xMgyxg@z>

---
 pkgs/by-name/go/golem/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/golem/package.nix b/pkgs/by-name/go/golem/package.nix
index 15eecbe9cd19..6d9a34f074de 100644
--- a/pkgs/by-name/go/golem/package.nix
+++ b/pkgs/by-name/go/golem/package.nix
@@ -117,7 +117,10 @@ rustPlatform.buildRustPackage rec {
     changelog = "https://github.com/golemcloud/golem/releases/tag/${src.tag}";
     homepage = "https://www.golem.cloud/";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ kmatasfp ];
+    maintainers = with lib.maintainers; [
+      bachp
+      kmatasfp
+    ];
     mainProgram = "golem-cli";
   };
 }
