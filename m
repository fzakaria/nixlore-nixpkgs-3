From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] berglas: add kamadorueda to maintainers
Date: Fri, 01 Jan 2027 21:45:25 +0000
Message-ID: <610312.patch.aeb354342ef8@nixpkgs.nixlore.dev>
In-Reply-To: <610312@nixpkgs.nixlore.dev>
References: <610312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610312/commits/aeb354342ef81acfcd6501d1f101080b6c64d731
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-6)
---
 pkgs/by-name/be/berglas/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/be/berglas/package.nix b/pkgs/by-name/be/berglas/package.nix
index dd40c9a73fec..4d29c071ea6c 100644
--- a/pkgs/by-name/be/berglas/package.nix
+++ b/pkgs/by-name/be/berglas/package.nix
@@ -64,6 +64,7 @@ buildGoModule (finalAttrs: {
     description = "Tool for managing secrets on Google Cloud";
     homepage = "https://github.com/GoogleCloudPlatform/berglas";
     license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kamadorueda ];
     mainProgram = "berglas";
   };
 })
