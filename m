From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixbit: 1.6.4 -> 1.6.5
Date: Tue, 22 Dec 2026 08:10:39 +0000
Message-ID: <605905.patch.9412d328f0f7@nixpkgs.nixlore.dev>
In-Reply-To: <605905@nixpkgs.nixlore.dev>
References: <605905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605905/commits/9412d328f0f71c491974e2512818e9ff9766a69d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixbit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nixbit/package.nix b/pkgs/by-name/ni/nixbit/package.nix
index 7def184b4748..93cd52193fbd 100644
--- a/pkgs/by-name/ni/nixbit/package.nix
+++ b/pkgs/by-name/ni/nixbit/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nixbit";
-  version = "1.6.4";
+  version = "1.6.5";
 
   src = fetchFromGitHub {
     owner = "pbek";
     repo = "nixbit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WNjR6qU3LMKwaD61TEiFwaIN4fU+ESWpU6jcSp9NNXk=";
+    hash = "sha256-jXIxnjG81aKEcJJkyGMWL6NnQeoyq2V+iICBB8TI+EI=";
   };
 
   nativeBuildInputs = [
