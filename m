From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] r2-for-cutter: revert accidental change to version info
Date: Tue, 16 Oct 2018 17:32:30 +0000
Message-ID: <48581.patch.6fdc16556490@nixpkgs.nixlore.dev>
In-Reply-To: <48581@nixpkgs.nixlore.dev>
References: <48581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48581/commits/6fdc1655649076262a93cddd4cb389457a0287e4
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/analysis/radare2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/analysis/radare2/default.nix b/pkgs/development/tools/analysis/radare2/default.nix
index a6dbb8e601fe..7e7f10ea7ff0 100644
--- a/pkgs/development/tools/analysis/radare2/default.nix
+++ b/pkgs/development/tools/analysis/radare2/default.nix
@@ -100,11 +100,11 @@ in {
     cs_sha256 = "1czzqj8zdjgh7h2ixi26ij3mm4bgm4xw2slin6fv73nic8yaw722";
   };
   r2-for-cutter = generic {
-    version_commit = "19720";
+    version_commit = "19349";
     gittap = "2.8.0-189-gf82b28982";
     gittip = "f82b289822825e4c7403734f3b95dfd7f5e4f725";
     rev = "f82b289822825e4c7403734f3b95dfd7f5e4f725";
-    version = "2018-08-13";
+    version = "2018-08-14";
     sha256 = "0zc2a09xmwbxphxd1b0ia0zm8323wfcmxwwx6k239681jj9qwgr1";
     cs_tip = "782ea67e17a391ca0d3faafdc365b335a1a8930a";
     cs_sha256 = "1maww4ir78a193pm3f8lr2kdkizi7rywn68ffa65ipyr7j4pl6i4";
