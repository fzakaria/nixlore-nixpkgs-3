From: "Sarah Brofeldt" <sarah@qtr.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-iam-authenticator: drop srhb as maintainer
Date: Tue, 29 Dec 2026 06:30:12 +0000
Message-ID: <608826.patch.56f5d21300fc@nixpkgs.nixlore.dev>
In-Reply-To: <608826@nixpkgs.nixlore.dev>
References: <608826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608826/commits/56f5d21300fc5e48a53c5d026f3a11fcf265be7e
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-iam-authenticator/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/aw/aws-iam-authenticator/package.nix b/pkgs/by-name/aw/aws-iam-authenticator/package.nix
index 0e5cd533fc56..10e81846eb7a 100644
--- a/pkgs/by-name/aw/aws-iam-authenticator/package.nix
+++ b/pkgs/by-name/aw/aws-iam-authenticator/package.nix
@@ -39,7 +39,6 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/kubernetes-sigs/aws-iam-authenticator/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
-      srhb
       ryan4yin
     ];
   };
