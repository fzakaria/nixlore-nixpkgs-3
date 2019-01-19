From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/science/misc/energyplus/default.nix
Date: Sat, 19 Jan 2019 09:32:19 +0000
Message-ID: <54307.patch.68dbfc2b51b6@nixpkgs.nixlore.dev>
In-Reply-To: <54307@nixpkgs.nixlore.dev>
References: <54307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54307/commits/68dbfc2b51b62e1f9d29b68920bdf882dca0e5aa
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: jluttine <jaakko.luttinen@iki.fi>
---
 pkgs/applications/science/misc/energyplus/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/misc/energyplus/default.nix b/pkgs/applications/science/misc/energyplus/default.nix
index 90cf9cc13a63..0a7b1196ecaa 100644
--- a/pkgs/applications/science/misc/energyplus/default.nix
+++ b/pkgs/applications/science/misc/energyplus/default.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation rec {
 
-  name = "energyplus";
+  pname = "energyplus";
   version = "9.0.1";
 
   src = fetchFromGitHub {
