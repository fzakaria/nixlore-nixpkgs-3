From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kepubify: enable structuredAttrs
Date: Wed, 16 Dec 2026 19:21:23 +0000
Message-ID: <603369.patch.03bf7e3ee4f1@nixpkgs.nixlore.dev>
In-Reply-To: <603369@nixpkgs.nixlore.dev>
References: <603369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603369/commits/03bf7e3ee4f14091aed6f61a68795e6e9604878a
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/kepubify/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ke/kepubify/package.nix b/pkgs/by-name/ke/kepubify/package.nix
index 1c729c41cf39..5d98e542e984 100644
--- a/pkgs/by-name/ke/kepubify/package.nix
+++ b/pkgs/by-name/ke/kepubify/package.nix
@@ -30,6 +30,8 @@ buildGoModule (finalAttrs: {
 
   doInstallCheck = true;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "EPUB to KEPUB converter";
     homepage = "https://pgaskin.net/kepubify";
