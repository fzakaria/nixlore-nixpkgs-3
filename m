From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freelens-bin: 2.1.0 -> 2.2.0
Date: Fri, 01 Jan 2027 10:26:23 +0000
Message-ID: <610100.patch.ddaf837b14cd@nixpkgs.nixlore.dev>
In-Reply-To: <610100@nixpkgs.nixlore.dev>
References: <610100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610100/commits/ddaf837b14cd3997bc7416d99b72e1616aa876c5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freelens-bin/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fr/freelens-bin/package.nix b/pkgs/by-name/fr/freelens-bin/package.nix
index 588f1018e932..a583313a4131 100644
--- a/pkgs/by-name/fr/freelens-bin/package.nix
+++ b/pkgs/by-name/fr/freelens-bin/package.nix
@@ -16,20 +16,20 @@
 let
 
   pname = "freelens-bin";
-  version = "2.1.0";
+  version = "2.2.0";
 
   sources = {
     x86_64-linux = {
       url = "https://github.com/freelensapp/freelens/releases/download/v${version}/Freelens-${version}-linux-amd64.AppImage";
-      hash = "sha256-D3xaJA7e5mTSXxwYKDp6Z62Y3PM/TQPMMZv1gb/tG9I=";
+      hash = "sha256-C7rz86/g7k9EmOcf93p2L4mvdmjTOjgoMO8DQydzcr4=";
     };
     aarch64-linux = {
       url = "https://github.com/freelensapp/freelens/releases/download/v${version}/Freelens-${version}-linux-arm64.AppImage";
-      hash = "sha256-yrYLSKDR/SryOLGfAXzALi/Oe/14M/b4dLWQxvsJ9gY=";
+      hash = "sha256-L9/j6YbxVBalWN+COskmix1k9mqVwnAQiGROf6Fm0wc=";
     };
     aarch64-darwin = {
       url = "https://github.com/freelensapp/freelens/releases/download/v${version}/Freelens-${version}-macos-arm64.dmg";
-      hash = "sha256-1OAVXEKego7dXA/dER4N/SGBDmONK6rJUaZ399ieYwA=";
+      hash = "sha256-J2ri6IrRbolVQBqFcLFKThqB/alhvYztRD+jYuILcm8=";
     };
   };
 
