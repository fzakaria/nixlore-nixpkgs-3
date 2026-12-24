From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pms: fix version
Date: Thu, 24 Dec 2026 22:36:12 +0000
Message-ID: <607070.patch.314e9245d36d@nixpkgs.nixlore.dev>
In-Reply-To: <607070@nixpkgs.nixlore.dev>
References: <607070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607070/commits/314e9245d36df360822b8a66c1d3ae0660b8ef16
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pm/pms/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pm/pms/package.nix b/pkgs/by-name/pm/pms/package.nix
index 103c2426379e..0480fa363a38 100644
--- a/pkgs/by-name/pm/pms/package.nix
+++ b/pkgs/by-name/pm/pms/package.nix
@@ -6,7 +6,7 @@
 
 buildGoModule {
   pname = "pms";
-  version = "unstable-2022-11-12";
+  version = "0.42-unstable-2022-11-12";
 
   src = fetchFromGitHub {
     owner = "kimtore";
