From: "Saverio" <saverio.g.guzzo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix url
Date: Tue, 29 Dec 2026 21:44:54 +0000
Message-ID: <609143.patch.f999c05cfdcd@nixpkgs.nixlore.dev>
In-Reply-To: <609143@nixpkgs.nixlore.dev>
References: <609143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609143/commits/f999c05cfdcd64dd84f463cf1c3e298a127ac029
X-GitHub-Login: saveriogzz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/ioskeley-mono/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/ioskeley-mono/default.nix b/pkgs/data/fonts/ioskeley-mono/default.nix
index dac3816567a6..2ee157b9ea3f 100644
--- a/pkgs/data/fonts/ioskeley-mono/default.nix
+++ b/pkgs/data/fonts/ioskeley-mono/default.nix
@@ -34,7 +34,7 @@ let
       inherit pname version;
 
       src = fetchzip {
-        url = "https://github.com/ahatem/IoskeleyMono/releases/download/${version}/${fileName}";
+        url = "https://github.com/ahatem/IoskeleyMono/releases/download/v${version}/${fileName}";
         stripRoot = false;
         inherit hash;
       };
