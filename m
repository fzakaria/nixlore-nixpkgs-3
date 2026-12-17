From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] stalwart_1.spam-filter: 3.0.5 -> 3.0.6
Date: Thu, 17 Dec 2026 07:58:43 +0000
Message-ID: <603561.patch.1ed922f89aca@nixpkgs.nixlore.dev>
In-Reply-To: <603561@nixpkgs.nixlore.dev>
References: <603561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603561/commits/1ed922f89acae11d25057602df5d199a9365201f
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* diff: https://github.com/stalwartlabs/spam-filter/compare/v3.0.5...v3.0.6
* changelog: https://github.com/stalwartlabs/spam-filter/releases/tag/v3.0.6
---
 pkgs/by-name/st/stalwart_1/spam-filter.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stalwart_1/spam-filter.nix b/pkgs/by-name/st/stalwart_1/spam-filter.nix
index 4ac69691d362..3ae5b2484bd3 100644
--- a/pkgs/by-name/st/stalwart_1/spam-filter.nix
+++ b/pkgs/by-name/st/stalwart_1/spam-filter.nix
@@ -9,13 +9,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "spam-filter";
-  version = "3.0.5";
+  version = "3.0.6";
 
   src = fetchFromGitHub {
     owner = "stalwartlabs";
     repo = "spam-filter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uIcO0VX1c0UfKlqk0Q4dUpm+RIaYcr1xpPSx7SQZcIY=";
+    hash = "sha256-78htEgzT5heME1Saicx8DXEFVRGvb1IG7qrv3nvbuRQ=";
   };
 
   __structuredAttrs = true;
