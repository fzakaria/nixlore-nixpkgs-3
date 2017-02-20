From: "Rafael de F. Ferreira" <rafael@rafaelferreira.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] idea-community: 2016.3.3 -> 2016.3.4
Date: Mon, 20 Feb 2017 17:41:57 +0000
Message-ID: <23022.patch.c0aed19541ef@nixpkgs.nixlore.dev>
In-Reply-To: <23022@nixpkgs.nixlore.dev>
References: <23022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23022/commits/c0aed19541ef260f699eb2be7ec3274047b359b5
X-GitHub-Login: rafaeldff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/idea/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/idea/default.nix b/pkgs/applications/editors/idea/default.nix
index 2ed8e505d46e..ef5022f58b3f 100644
--- a/pkgs/applications/editors/idea/default.nix
+++ b/pkgs/applications/editors/idea/default.nix
@@ -172,12 +172,12 @@ in
 
   idea-community = buildIdea rec {
     name = "idea-community-${version}";
-    version = "2016.3.3";
+    version = "2016.3.4";
     description = "Integrated Development Environment (IDE) by Jetbrains, community edition";
     license = stdenv.lib.licenses.asl20;
     src = fetchurl {
       url = "https://download.jetbrains.com/idea/ideaIC-${version}.tar.gz";
-      sha256 = "1v9rzfj84fyz3m3b6bh45jns8wcil9n8f8mfha0x8m8534r6w368";
+      sha256 = "712dccd726b43e2187e8025a6effb711d35310b36d553dbf7bf85400ec1cec15";
     };
     wmClass = "jetbrains-idea-ce";
   };
