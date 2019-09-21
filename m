From: "Riley Inman" <rileyminman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] iosevka: Add comment to document privateBuildPlan
Date: Sat, 21 Sep 2019 17:05:35 +0000
Message-ID: <69219.patch.dd2f02678039@nixpkgs.nixlore.dev>
In-Reply-To: <69219@nixpkgs.nixlore.dev>
References: <69219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69219/commits/dd2f026780399cf11c47fcf6085145b25b14307e
X-GitHub-Login: rileyinman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/iosevka/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/data/fonts/iosevka/default.nix b/pkgs/data/fonts/iosevka/default.nix
index 274c4b188b5f..a1461032f1b8 100644
--- a/pkgs/data/fonts/iosevka/default.nix
+++ b/pkgs/data/fonts/iosevka/default.nix
@@ -3,6 +3,15 @@
 
 # Custom font set options.
 # See https://github.com/be5invis/Iosevka#build-your-own-style
+# Ex:
+# privateBuildPlan = {
+#   family = "Iosevka Expanded";
+#
+#   design = [
+#     "sans"
+#     "expanded"
+#   ];
+# };
 , privateBuildPlan ? null
 # Extra parameters. Can be used for ligature mapping.
 , extraParameters ? null
