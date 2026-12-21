From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nzbhydra2: 9.4.0 -> 9.5.0
Date: Mon, 21 Dec 2026 10:13:55 +0000
Message-ID: <605413.patch.6b31b9d5e87b@nixpkgs.nixlore.dev>
In-Reply-To: <605413@nixpkgs.nixlore.dev>
References: <605413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605413/commits/6b31b9d5e87b63031baf8438842c6a8bbdd1bfe7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nz/nzbhydra2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nz/nzbhydra2/package.nix b/pkgs/by-name/nz/nzbhydra2/package.nix
index 6f06fb7f68c8..6d2cd1a49d2f 100644
--- a/pkgs/by-name/nz/nzbhydra2/package.nix
+++ b/pkgs/by-name/nz/nzbhydra2/package.nix
@@ -13,13 +13,13 @@
 }:
 
 let
-  version = "9.4.0";
+  version = "9.5.0";
 
   src = fetchFromGitHub {
     owner = "theotherp";
     repo = "nzbhydra2";
     tag = "v${version}";
-    hash = "sha256-Hl6WmvE0KgaxmuybOqmvaZ2i1nS6eJUyw2kYMyMiwnA=";
+    hash = "sha256-JDd4VvaFUJJ/y38sqw5ktszGdSrSOAEeOwrn4Uhz5Ac=";
   };
 
   # Skip some plugins not required for NixOS packaging to reduce required dependencies.
