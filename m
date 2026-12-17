From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.ics-query: relax x-wr-timezone dep
Date: Thu, 17 Dec 2026 06:09:04 +0000
Message-ID: <603520.patch.140ceca15b65@nixpkgs.nixlore.dev>
In-Reply-To: <603520@nixpkgs.nixlore.dev>
References: <603520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603520/commits/140ceca15b658bac79da278f0c8253561a203a2d
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/ics-query/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ic/ics-query/package.nix b/pkgs/by-name/ic/ics-query/package.nix
index b22bc87238cc..d47acdc631df 100644
--- a/pkgs/by-name/ic/ics-query/package.nix
+++ b/pkgs/by-name/ic/ics-query/package.nix
@@ -47,6 +47,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "recurring-ical-events"
     "tzdata"
     "tzlocal"
+    "x-wr-timezone"
   ];
 
   pythonImportsCheck = [
