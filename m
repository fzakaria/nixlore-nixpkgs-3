From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] notion-app: add phanirithvij as maintainer
Date: Tue, 22 Dec 2026 18:41:50 +0000
Message-ID: <606056.patch.73cc736f8684@nixpkgs.nixlore.dev>
In-Reply-To: <606056@nixpkgs.nixlore.dev>
References: <606056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606056/commits/73cc736f868412b7ef571c34015006e063e884fb
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/no/notion-app/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/no/notion-app/package.nix b/pkgs/by-name/no/notion-app/package.nix
index cf4cb419ab5b..bbc82aa08bb0 100644
--- a/pkgs/by-name/no/notion-app/package.nix
+++ b/pkgs/by-name/no/notion-app/package.nix
@@ -16,6 +16,7 @@ let
     license = lib.licenses.unfree; # https://app.notion.com/terms
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = with lib.maintainers; [
+      phanirithvij # linux maintainance
       pradyuman
       xiaoxiangmoe
     ];
