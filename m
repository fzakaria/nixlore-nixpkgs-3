From: "James Brink" <brink.james@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mcp-nixos: add malix as maintainer
Date: Fri, 01 Jan 2027 22:54:28 +0000
Message-ID: <610343.patch.3cb25a444f1f@nixpkgs.nixlore.dev>
In-Reply-To: <610343@nixpkgs.nixlore.dev>
References: <610343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610343/commits/3cb25a444f1fa062937ff2263a4e183cd098f6e4
X-GitHub-Login: jamesbrink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-nixos/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mc/mcp-nixos/package.nix b/pkgs/by-name/mc/mcp-nixos/package.nix
index 23051cd4f17c..4954bfc81d42 100644
--- a/pkgs/by-name/mc/mcp-nixos/package.nix
+++ b/pkgs/by-name/mc/mcp-nixos/package.nix
@@ -47,6 +47,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     maintainers = with lib.maintainers; [
       amadejkastelic
       jamesbrink
+      malix
     ];
     mainProgram = "mcp-nixos";
   };
