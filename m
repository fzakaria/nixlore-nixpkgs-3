From: "AtilaSaraiva" <atilasaraiva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wolframscript: src 14.1.0 -> 15.0.0
Date: Fri, 25 Dec 2026 04:53:20 +0000
Message-ID: <607126.patch.7928fe5b67a3@nixpkgs.nixlore.dev>
In-Reply-To: <607126@nixpkgs.nixlore.dev>
References: <607126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607126/commits/7928fe5b67a3f1806c0a0f6e5ecafed91cd7dab7
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wolfram-engine/l10ns.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/wo/wolfram-engine/l10ns.nix b/pkgs/by-name/wo/wolfram-engine/l10ns.nix
index b362e6de0594..77d2c6173a89 100644
--- a/pkgs/by-name/wo/wolfram-engine/l10ns.nix
+++ b/pkgs/by-name/wo/wolfram-engine/l10ns.nix
@@ -10,6 +10,13 @@ let
     lib.flip map
       # N.B. Versions in this list should be ordered from newest to oldest.
       [
+        {
+          version = "15.0.0";
+          lang = "en";
+          language = "English";
+          sha256 = "5352d1e544db742a9ae493770e5b87e08abb605f8a7d96d9c77e585551c032ee";
+          installer = "WolframEngine_15_LIN.sh";
+        }
         {
           version = "14.1.0";
           lang = "en";
