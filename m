From: "kpbaks" <kristoffer.pbs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] kafkactl: add kpbaks as maintainer
Date: Tue, 15 Dec 2026 13:01:43 +0000
Message-ID: <602765.patch.bba259e5eec7@nixpkgs.nixlore.dev>
In-Reply-To: <602765@nixpkgs.nixlore.dev>
References: <602765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602765/commits/bba259e5eec74ec13fcf2b99f1cb65df314b7004
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kafkactl/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ka/kafkactl/package.nix b/pkgs/by-name/ka/kafkactl/package.nix
index 316580dcfcff..8ee913f6e096 100644
--- a/pkgs/by-name/ka/kafkactl/package.nix
+++ b/pkgs/by-name/ka/kafkactl/package.nix
@@ -33,6 +33,6 @@ buildGo127Module (finalAttrs: {
       - directly access kafka clusters inside your kubernetes cluster
     '';
     license = lib.licenses.asl20;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ kpbaks ];
   };
 })
