From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.bgutil-ytdlp-pot-provider: adopt maintenance
Date: Wed, 16 Dec 2026 22:09:32 +0000
Message-ID: <603427.patch.4652aa35953f@nixpkgs.nixlore.dev>
In-Reply-To: <603427@nixpkgs.nixlore.dev>
References: <603427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603427/commits/4652aa35953f932aaed36b4f524ac58503d104c8
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216220932.Z99zK_j_F_yscwNzRekw7c0cP53bHsF8l8XLDcCg9dU@z>

---
 .../python-modules/bgutil-ytdlp-pot-provider/default.nix        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/bgutil-ytdlp-pot-provider/default.nix b/pkgs/development/python-modules/bgutil-ytdlp-pot-provider/default.nix
index 1327a6463c4e..fb56197e0ac1 100644
--- a/pkgs/development/python-modules/bgutil-ytdlp-pot-provider/default.nix
+++ b/pkgs/development/python-modules/bgutil-ytdlp-pot-provider/default.nix
@@ -81,7 +81,7 @@ buildPythonPackage rec {
     description = "Proof-of-origin token provider plugin for yt-dlp";
     homepage = "https://github.com/Brainicism/bgutil-ytdlp-pot-provider";
     license = lib.licenses.gpl3Only;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.mynacol ];
     mainProgram = "bgutil-ytdlp-pot-provider";
   };
 }
