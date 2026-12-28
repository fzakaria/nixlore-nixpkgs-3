From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tgrep: 1.3.3 -> 1.3.4
Date: Mon, 28 Dec 2026 19:30:27 +0000
Message-ID: <608625.patch.ca40d05c334e@nixpkgs.nixlore.dev>
In-Reply-To: <608625@nixpkgs.nixlore.dev>
References: <608625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608625/commits/ca40d05c334ecb213db5fdf5d9e8a608a736d24d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tg/tgrep/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tg/tgrep/package.nix b/pkgs/by-name/tg/tgrep/package.nix
index 24e444ec579a..4ceb4bb0e075 100644
--- a/pkgs/by-name/tg/tgrep/package.nix
+++ b/pkgs/by-name/tg/tgrep/package.nix
@@ -12,7 +12,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tgrep";
-  version = "1.3.3";
+  version = "1.3.4";
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
 
@@ -20,10 +20,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "microsoft";
     repo = "tgrep";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4+Po6eOI1phcHpTTfeXt4FwipNNM3/SmcruXPWgGNws=";
+    hash = "sha256-3xWQBRmxcFen90AfxjmZyTYhgQI/STCQPx72OEXs0E4=";
   };
 
-  cargoHash = "sha256-XiQbIIqsxaOPMNYjvi95E47tF2nm2Xr27xp04OdQrPY=";
+  cargoHash = "sha256-fSq+aDlFHFeUXlKnzlgK50CZIEOw1IqWnIqHtsm1ZR0=";
 
   nativeBuildInputs = [ pkg-config ];
 
