From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iosevka: 34.9.2 -> 34.10.0
Date: Fri, 01 Jan 2027 04:47:15 +0000
Message-ID: <610049.patch.9cc38cae5094@nixpkgs.nixlore.dev>
In-Reply-To: <610049@nixpkgs.nixlore.dev>
References: <610049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610049/commits/9cc38cae50945a1171a5fe451fcb8daf6b0d942f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/io/iosevka/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/io/iosevka/package.nix b/pkgs/by-name/io/iosevka/package.nix
index 6bcc9b7ddf99..6308fd6a3874 100644
--- a/pkgs/by-name/io/iosevka/package.nix
+++ b/pkgs/by-name/io/iosevka/package.nix
@@ -59,16 +59,16 @@ assert (extraParameters != null) -> set != null;
 
 buildNpmPackage rec {
   pname = "Iosevka${toString set}";
-  version = "34.9.2";
+  version = "34.10.0";
 
   src = fetchFromGitHub {
     owner = "be5invis";
     repo = "iosevka";
     tag = "v${version}";
-    hash = "sha256-/wT9TH212ytHM8nntUc9Hh+jMPtaA0WbFdavlFvH/s0=";
+    hash = "sha256-RSx8epPIDpq0BTCjdrlSo8XxOq3stPNMKvyHbGZHWCc=";
   };
 
-  npmDepsHash = "sha256-s5LRnu0uf3A5regz69utkA0rn8ntA0TM594r/1ZCuwo=";
+  npmDepsHash = "sha256-G/KsfkVaqe2EXDhIZPbyqHxV596DWZS7pOaBeA5C8EA=";
   nodejs = nodejs_latest;
 
   nativeBuildInputs = [
