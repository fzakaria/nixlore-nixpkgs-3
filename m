From: "Victor Luft" <victor@luft.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sublime-merge-dev: 1115 -> 2011
Date: Tue, 26 May 2020 15:53:58 +0000
Message-ID: <88952.patch.2432d8a170c6@nixpkgs.nixlore.dev>
In-Reply-To: <88952@nixpkgs.nixlore.dev>
References: <88952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88952/commits/2432d8a170c6731f7e28d1b1f950efd616a7c611
X-GitHub-Login: victorluft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/version-management/sublime-merge/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/sublime-merge/default.nix b/pkgs/applications/version-management/sublime-merge/default.nix
index 2734028866e7..a1cb2a2ea952 100644
--- a/pkgs/applications/version-management/sublime-merge/default.nix
+++ b/pkgs/applications/version-management/sublime-merge/default.nix
@@ -9,8 +9,8 @@ in {
   } {};
 
   sublime-merge-dev = common {
-    buildVersion = "1115";
-    sha256 = "0dwgc9libqipwdgdc84maj1i3c8hbadz2318x1pibl6hbqy15bxl";
+    buildVersion = "2011";
+    sha256 = "0r5qqappaiicc4srk08az2vx42m7b6a75yn2ji5pv4w4085hlrzp";
     dev = true;
   } {};
 }
