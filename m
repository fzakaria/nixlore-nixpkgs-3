From: "yarncat" <git@yarncat.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tangled-tg: fix vendorHash
Date: Mon, 28 Dec 2026 19:29:43 +0000
Message-ID: <608624.patch.24997457a2b5@nixpkgs.nixlore.dev>
In-Reply-To: <608624@nixpkgs.nixlore.dev>
References: <608624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608624/commits/24997457a2b55efccc8b938ba16c6162fd5472c5
X-GitHub-Login: yaaaarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tangled-tg/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/tangled-tg/package.nix b/pkgs/by-name/ta/tangled-tg/package.nix
index 15e223aa7f7e..bfefc9524873 100644
--- a/pkgs/by-name/ta/tangled-tg/package.nix
+++ b/pkgs/by-name/ta/tangled-tg/package.nix
@@ -22,7 +22,7 @@ buildGoModule (finalAttrs: {
     hash = "sha256-O4f8CkYTJ/mDYt/WKeFqS8Yzi6qmGijWc88XWIt7AFw=";
   };
 
-  vendorHash = "sha256-J6cQXYq2vsbjd1yrlFV4bdW6aEE9henQCnOWSD4pcH4=";
+  vendorHash = "sha256-H9uPTUXh4vIu3DPRaJCKRcraM2WQ0EgwcHG1p9iGCnM=";
   subPackages = [ "cmd/tg" ] ++ lib.optionals withMcp [ "cmd/tgmcp" ];
 
   nativeBuildInputs = [
