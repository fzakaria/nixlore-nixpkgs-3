From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] activemq: 6.2.4 -> 6.4.1
Date: Mon, 27 Apr 2026 20:56:56 +0000
Message-ID: <514191.patch.dd1f8b7bde23@nixpkgs.nixlore.dev>
In-Reply-To: <514191@nixpkgs.nixlore.dev>
References: <514191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514191/commits/dd1f8b7bde23ae44c0774eac4057c4f82a196d29
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/activemq/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ac/activemq/package.nix b/pkgs/by-name/ac/activemq/package.nix
index 74d1945fe61f..a1bfc00c7c28 100644
--- a/pkgs/by-name/ac/activemq/package.nix
+++ b/pkgs/by-name/ac/activemq/package.nix
@@ -6,11 +6,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "activemq";
-  version = "6.2.4";
+  version = "6.4.1";
 
   src = fetchurl {
     url = "mirror://apache/activemq/${finalAttrs.version}/apache-activemq-${finalAttrs.version}-bin.tar.gz";
-    hash = "sha256-/jvyO8cDQ666i8J53SXPS5WyBmN5GZwK6TVaDxXxJhM=";
+    hash = "sha256-Ck1z7lgfCr11OXywun4NGHAlo93uGa6BXqyusB//Tfs=";
   };
 
   installPhase = ''
