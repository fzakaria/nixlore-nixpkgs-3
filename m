From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syswatch: 0.14.7 -> 0.14.8
Date: Wed, 23 Dec 2026 14:39:57 +0000
Message-ID: <606444.patch.037ad65878f8@nixpkgs.nixlore.dev>
In-Reply-To: <606444@nixpkgs.nixlore.dev>
References: <606444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606444/commits/037ad65878f8e6783ae53a90db9bde077459afc5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syswatch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sy/syswatch/package.nix b/pkgs/by-name/sy/syswatch/package.nix
index 8515a80e2316..222fda6a6a55 100644
--- a/pkgs/by-name/sy/syswatch/package.nix
+++ b/pkgs/by-name/sy/syswatch/package.nix
@@ -9,18 +9,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "syswatch";
-  version = "0.14.7";
+  version = "0.14.8";
 
   src = fetchFromGitHub {
     owner = "matthart1983";
     repo = "syswatch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-d+ot8Y/6WGxAaYWYPPnwK6JEJZPTZyHg2ug9cFqHKEk=";
+    hash = "sha256-+6x7V7eQ5rk7uw4U9NcaQYmELZs6H3znLniZGKrIlgg=";
   };
 
   __structuredAttrs = true;
 
-  cargoHash = "sha256-S9H1YXjx4ntH7puF31IhxKkg7XDuSBcOLlnqWJTzxic=";
+  cargoHash = "sha256-sKi7SIcWthZt2n0hhyzziOBEg34QxcIZMo//a6yskWc=";
 
   nativeBuildInputs = [ pkg-config ];
 
