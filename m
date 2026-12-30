From: "Oto" <80453846+ntrop6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] shiori-rpc: init at 3.4.0
Date: Wed, 30 Dec 2026 14:16:58 +0000
Message-ID: <609451.patch.40663025ae14@nixpkgs.nixlore.dev>
In-Reply-To: <609451@nixpkgs.nixlore.dev>
References: <609451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609451/commits/40663025ae14285fac431ba8f8cee5ae4990f04b
X-GitHub-Login: ntrop6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230141658.NGi7EDjtldfkDfA19POXP7BMTKbNtHMfcxjpZcKXUSs@z>

---
 pkgs/by-name/sh/shiori-rpc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sh/shiori-rpc/package.nix b/pkgs/by-name/sh/shiori-rpc/package.nix
index 6c84154c4913..d719d7b519e7 100644
--- a/pkgs/by-name/sh/shiori-rpc/package.nix
+++ b/pkgs/by-name/sh/shiori-rpc/package.nix
@@ -22,6 +22,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "shiori-rpc";
   version = "3.4.0";
 
+    __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "lennmoe";
     repo = "shiori";
