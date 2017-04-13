From: "Jose San Leandro" <jose.sanleandro@osoco.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Jetbrains Idea-Ultimate 2016.3 -> 2017.1
Date: Thu, 13 Apr 2017 08:42:30 +0000
Message-ID: <24870.patch.789823d3cae2@nixpkgs.nixlore.dev>
In-Reply-To: <24870@nixpkgs.nixlore.dev>
References: <24870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24870/commits/789823d3cae2a62dc4bb4ee7fa37fb1afa59bb9b
X-GitHub-Login: rydnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/idea/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/idea/default.nix b/pkgs/applications/editors/idea/default.nix
index 94deea32d2cb..23e0b76e7938 100644
--- a/pkgs/applications/editors/idea/default.nix
+++ b/pkgs/applications/editors/idea/default.nix
@@ -208,12 +208,12 @@ in
 
   idea-ultimate = buildIdea rec {
     name = "idea-ultimate-${version}";
-    version = "2016.3.4";
+    version = "2017.1";
     description = "Integrated Development Environment (IDE) by Jetbrains, requires paid license";
     license = stdenv.lib.licenses.unfree;
     src = fetchurl {
       url = "https://download.jetbrains.com/idea/ideaIU-${version}.tar.gz";
-      sha256 = "1ichjrdmnhyqv9cr73d8kif9l53k3x36i8js8nf9cmkbhdsfckn3";
+      sha256 = "4508a4b7b30fb97c02975d72ec5116a3a6fedc2a76758f4087f62cef2b94a8a0";
     };
     wmClass = "jetbrains-idea";
   };
