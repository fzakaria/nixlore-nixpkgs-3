From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tock: 2.1.0 -> 2.5.0
Date: Sat, 28 Nov 2026 22:15:10 +0000
Message-ID: <594745.patch.fc826e20b338@nixpkgs.nixlore.dev>
In-Reply-To: <594745@nixpkgs.nixlore.dev>
References: <594745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594745/commits/fc826e20b338be73abcbccc01240f92d53a3cdd8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tock/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/tock/package.nix b/pkgs/by-name/to/tock/package.nix
index fe3132988e00..29d42b7a315f 100644
--- a/pkgs/by-name/to/tock/package.nix
+++ b/pkgs/by-name/to/tock/package.nix
@@ -8,17 +8,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "tock";
-  version = "2.1.0";
+  version = "2.5.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "kriuchkov";
     repo = "tock";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RGgBsuB169NbFj+neqyX/OJU872V4X65+wE+B73lfj4=";
+    hash = "sha256-UpsETfWyH6oSuOimxuYpc5Qe1sYLsJjl2T4/9tRBw08=";
   };
 
-  vendorHash = "sha256-D7753Yu4NGE4AdTyDtLCM+nCZJHj9Eb5aP1STehARQo=";
+  vendorHash = "sha256-ZVlozOSBlNFbpImyDi1UmtKGpBnRU68QMgsT6kaEiPA=";
 
   ldflags = [
     "-s"
