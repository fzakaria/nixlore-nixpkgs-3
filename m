From: "Alexei Boronine" <alexei.boronine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Fix downloads for IDEA editor
Date: Sat, 07 Feb 2015 01:34:34 +0000
Message-ID: <6211.patch.75fa5fa6a415@nixpkgs.nixlore.dev>
In-Reply-To: <6211@nixpkgs.nixlore.dev>
References: <6211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6211/commits/75fa5fa6a415490b462f7ec3e5e37e427488b7e3
X-GitHub-Login: boronine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/idea/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/idea/default.nix b/pkgs/applications/editors/idea/default.nix
index 734f88722a5e..9576ee4be7e1 100644
--- a/pkgs/applications/editors/idea/default.nix
+++ b/pkgs/applications/editors/idea/default.nix
@@ -232,8 +232,8 @@ in
     description = "Integrated Development Environment (IDE) by Jetbrains, community edition";
     license = stdenv.lib.licenses.asl20;
     src = fetchurl {
-      url = "http://download-ln.jetbrains.com/idea/ideaIC-${version}.tar.gz";
-      sha256 = "01wcpzdahkh3li2l3k2bgirnlp7hdxk9y1kyrxc3d9d1nazq8wqn";
+      url = "https://download.jetbrains.com/idea/ideaIC-${version}.tar.gz";
+      sha256 = "167384bfb2a1a53658cf7e069f666ff05c6a737c4bcc4145a4034ea8dabf8c07";
     };
   };
 
@@ -244,8 +244,8 @@ in
     description = "Integrated Development Environment (IDE) by Jetbrains, requires paid license";
     license = stdenv.lib.licenses.unfree;
     src = fetchurl {
-      url = "http://download-ln.jetbrains.com/idea/ideaIU-${version}.tar.gz";
-      sha256 = "1zkqigdh9l1f3mjjvxsp7b7vc93v5ylvxa1dfpclzmfbzna7h69s";
+      url = "https://download.jetbrains.com/idea/ideaIU-${version}.tar.gz";
+      sha256 = "3a197894fdcbd54fd9752da8bea92f7b24b6cf3a57f72d651d2ed004db8b78fe";
     };
   };
 
