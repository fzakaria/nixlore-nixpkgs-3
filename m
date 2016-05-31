From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] postgresql92: 9.2.15 -> 9.2.16
Date: Tue, 31 May 2016 13:51:55 +0000
Message-ID: <15863.patch.fe5e3c2e59b5@nixpkgs.nixlore.dev>
In-Reply-To: <15863@nixpkgs.nixlore.dev>
References: <15863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15863/commits/fe5e3c2e59b5dd401890e0143406b5c9abb8ce73
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
index 541d716234fa..3c401d17347d 100644
--- a/pkgs/servers/sql/postgresql/default.nix
+++ b/pkgs/servers/sql/postgresql/default.nix
@@ -80,9 +80,9 @@ in {
   };
 
   postgresql92 = common {
-    version = "9.2.15";
+    version = "9.2.16";
     psqlSchema = "9.2";
-    sha256 = "0q1yahkfys78crf59avp02ibd0lp3z7h626xchyfi6cqb03livbw";
+    sha256 = "048vfkq58kkhcrw5vj4vplgvxia1k0lrbhbi30b2iy3bf2w4q5nj";
   };
 
   postgresql93 = common {
