From: =?utf-8?q?Eduardo_Quir=C3=B3s?= <39096810+equirosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] Update pkgs/development/tools/lazygit/default.nix
Date: Fri, 15 Nov 2019 20:47:48 +0000
Message-ID: <73471.patch.6ddb1d9fbeaa@nixpkgs.nixlore.dev>
In-Reply-To: <73471@nixpkgs.nixlore.dev>
References: <73471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73471/commits/6ddb1d9fbeaa56a53d6edb274c6671710f4c3820
X-GitHub-Login: equirosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Daniel Schaefer <git@danielschaefer.me>
---
 pkgs/development/tools/lazygit/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/lazygit/default.nix b/pkgs/development/tools/lazygit/default.nix
index aed285b80528..d06f63e1246d 100644
--- a/pkgs/development/tools/lazygit/default.nix
+++ b/pkgs/development/tools/lazygit/default.nix
@@ -11,7 +11,7 @@ buildGoPackage rec {
   src = fetchFromGitHub {
     owner = "jesseduffield";
     repo = pname;
-    rev = "963c034b481e6676656e981cbc8e2f923cc1ac41";
+    rev = "v${version}";
     sha256 = "1xh564h7hb8bi8w1sn65vb6hkr0f88vaz7qsdg2aay5l72709j9p";
   };
 
