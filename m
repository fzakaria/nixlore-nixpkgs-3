From: "Christopher Kaster" <me@atomicptr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] defold: fix hash for 1.14.2
Date: Tue, 15 Dec 2026 13:12:24 +0000
Message-ID: <602768.patch.10338477b377@nixpkgs.nixlore.dev>
In-Reply-To: <602768@nixpkgs.nixlore.dev>
References: <602768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602768/commits/10338477b377d7913c01fc8fa5637ba4eef018d1
X-GitHub-Login: atomicptr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/defold/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/defold/package.nix b/pkgs/by-name/de/defold/package.nix
index b5832156b048..e32e058cfaa4 100644
--- a/pkgs/by-name/de/defold/package.nix
+++ b/pkgs/by-name/de/defold/package.nix
@@ -45,7 +45,7 @@ let
 
     src = fetchurl {
       url = "https://github.com/defold/defold/releases/download/${version}/Defold-x86_64-linux.tar.gz";
-      hash = "sha256-WvId8rKxBg9J/Aqz00XYtuevRbpgSJxril/pXCObTxs=";
+      hash = "sha256-PonhK3iN5A7WDMagAhGZYdAaBNoQ7EBXIPsNAMduFvM=";
     };
 
     dontBuild = true;
