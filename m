From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] incus-compose: 1.4.2 -> 1.5.2
Date: Tue, 29 Dec 2026 23:21:48 +0000
Message-ID: <609198.patch.d6afe8d38137@nixpkgs.nixlore.dev>
In-Reply-To: <609198@nixpkgs.nixlore.dev>
References: <609198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609198/commits/d6afe8d38137b336d7069ab29307ace656c325d3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/incus-compose/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/incus-compose/package.nix b/pkgs/by-name/in/incus-compose/package.nix
index 75665699b745..3027e50f9cbc 100644
--- a/pkgs/by-name/in/incus-compose/package.nix
+++ b/pkgs/by-name/in/incus-compose/package.nix
@@ -7,17 +7,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "incus-compose";
-  version = "1.4.2";
+  version = "1.5.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "lxc";
     repo = "incus-compose";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-f+OO0g5Ol6QQBSkI8ksKHDrYkZG4311yGkqIjezGxNs=";
+    hash = "sha256-/WlZEB2KoipqtTYqbF7X5LzuU6S0Y6qLEAQgHmRu3Bk=";
   };
 
-  vendorHash = "sha256-HDVaLqOG5G3YyYpERHi5RKtmkmyI1AkqBEqshF6B3q4=";
+  vendorHash = "sha256-EzsJ6veSZd/ZGWRYwxPgrLfzJoRH5jKeajURhkBP9Eg=";
 
   subPackages = [ "cmd/incus-compose" ];
 
