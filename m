From: "Eric Ren" <546296+rencire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] removed extra period
Date: Sun, 22 Sep 2019 01:09:35 +0000
Message-ID: <69233.patch.7c6c876e4799@nixpkgs.nixlore.dev>
In-Reply-To: <69233@nixpkgs.nixlore.dev>
References: <69233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69233/commits/7c6c876e47990e8e841b4c05e41141e1da896466
X-GitHub-Login: rencire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/version-control/lefthook/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/version-control/lefthook/default.nix b/pkgs/development/tools/version-control/lefthook/default.nix
index 6a1063d9288c..663b88f1e229 100644
--- a/pkgs/development/tools/version-control/lefthook/default.nix
+++ b/pkgs/development/tools/version-control/lefthook/default.nix
@@ -15,7 +15,7 @@ buildGoModule rec {
   modSha256 = "0mjhw778x40c2plmjlkiry4rwvr9xkz65b88a61j86liv2plbmq2";
 
   meta = with stdenv.lib; {
-    description = "Fast and powerful Git hooks manager for any type of projects.";
+    description = "Fast and powerful Git hooks manager for any type of projects";
     homepage = https://evilmartians.com/chronicles/lefthook-knock-your-teams-code-back-into-shape?utm_source=lefthook;
     license = licenses.mit;
     maintainers = with maintainers; [ rencire ];
