From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] remove duplicate string
Date: Sun, 26 Aug 2018 01:14:41 +0000
Message-ID: <45638.patch.1a05952f4423@nixpkgs.nixlore.dev>
In-Reply-To: <45638@nixpkgs.nixlore.dev>
References: <45638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45638/commits/1a05952f442393a2a489f2d47c9a42e839af7ea9
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/incron/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/incron/default.nix b/pkgs/tools/system/incron/default.nix
index d29575f8be33..29e3b88acc8e 100644
--- a/pkgs/tools/system/incron/default.nix
+++ b/pkgs/tools/system/incron/default.nix
@@ -5,7 +5,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "ar-";
     repo = "incron";
-    rev = "incron-0.5.12";
+    rev = name;
     sha256 = "11d5f98cjafiv9h9zzzrw2s06s2fvdg8gp64km7mdprd2xmy6dih";
   };
 
