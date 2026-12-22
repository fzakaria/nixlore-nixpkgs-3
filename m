From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rime-wanxiang: 18.2.4 -> 18.4.1
Date: Tue, 22 Dec 2026 04:52:49 +0000
Message-ID: <605854.patch.129c51f675da@nixpkgs.nixlore.dev>
In-Reply-To: <605854@nixpkgs.nixlore.dev>
References: <605854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605854/commits/129c51f675da316e63c489e9eb43e788af980a41
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rime-wanxiang/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ri/rime-wanxiang/package.nix b/pkgs/by-name/ri/rime-wanxiang/package.nix
index b1982c9a4c19..1acefa26b574 100644
--- a/pkgs/by-name/ri/rime-wanxiang/package.nix
+++ b/pkgs/by-name/ri/rime-wanxiang/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "rime-wanxiang";
-  version = "18.2.4";
+  version = "18.4.1";
 
   src = fetchFromGitHub {
     owner = "amzxyz";
     repo = "rime-wanxiang";
     tag = "v" + finalAttrs.version;
-    hash = "sha256-HFtGqkCpMKOYXCDWrf3HoOr41GZboewzDsYYGtr4NkI=";
+    hash = "sha256-5tkRvkAgElKTBv4RXB88FaNUxBRY9L3Y1FLBa1g6QiE=";
   };
 
   installPhase = ''
