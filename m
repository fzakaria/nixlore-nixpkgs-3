From: "John Mercier" <moaxcp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] visualvm update homepage
Date: Sat, 12 Oct 2019 00:19:41 +0000
Message-ID: <71010.patch.0811095d845a@nixpkgs.nixlore.dev>
In-Reply-To: <71010@nixpkgs.nixlore.dev>
References: <71010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71010/commits/0811095d845a6689389b0b4e3d7b7f558c3a8884
X-GitHub-Login: moaxcp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/java/visualvm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/java/visualvm/default.nix b/pkgs/development/tools/java/visualvm/default.nix
index 3d0ff33d5b5a..4dd6c1efc900 100644
--- a/pkgs/development/tools/java/visualvm/default.nix
+++ b/pkgs/development/tools/java/visualvm/default.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
       capability of monitoring and performance analysis for the Java
       SE platform.
     '';
-    homepage = https://visualvm.java.net/;
+    homepage = "https://visualvm.github.io";
     license = licenses.gpl2ClasspathPlus;
     platforms = platforms.all;
     maintainers = with maintainers; [ michalrus moaxcp ];
