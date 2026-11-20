From: "Long Huynh Huu" <long@putputlaw.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] tracy: add davidkern as maintainer
Date: Fri, 20 Nov 2026 15:06:53 +0000
Message-ID: <590887.patch.4853ce5b7094@nixpkgs.nixlore.dev>
In-Reply-To: <590887@nixpkgs.nixlore.dev>
References: <590887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590887/commits/4853ce5b7094787f113e3160ceacba6c0f1f5f6a
X-GitHub-Login: cornservant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120150653.nsCZBm266fbeM3TmHqufTRhCHyQlSnFu4I9rmiZ9NGE@z>

---
 pkgs/by-name/tr/tracy/package-versions.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/tr/tracy/package-versions.nix b/pkgs/by-name/tr/tracy/package-versions.nix
index 7209d58ecbaa..d11552a2588f 100644
--- a/pkgs/by-name/tr/tracy/package-versions.nix
+++ b/pkgs/by-name/tr/tracy/package-versions.nix
@@ -187,6 +187,7 @@ let
         maintainers = with lib.maintainers; [
           mpickering
           nagisa
+          davidkern
         ];
         platforms = lib.platforms.linux ++ lib.optionals (!withWayland) lib.platforms.darwin;
       };
