From: "Ronny Pfannschmidt" <ronny.pfannschmidt@redhat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remove myself from maintainers/enpass
Date: Mon, 08 May 2017 20:29:07 +0000
Message-ID: <25625.patch.d94dbc31b070@nixpkgs.nixlore.dev>
In-Reply-To: <25625@nixpkgs.nixlore.dev>
References: <25625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25625/commits/d94dbc31b0701e4be5485ebf392dbca7bef291b7
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as i am no longer using nixos
---
 lib/maintainers.nix                    | 1 -
 pkgs/tools/security/enpass/default.nix | 1 -
 2 files changed, 2 deletions(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index a9d44984e5d2..26edaa0c33ba 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -458,7 +458,6 @@
   roconnor = "Russell O'Connor <roconnor@theorem.ca>";
   romildo = "José Romildo Malaquias <malaquias@gmail.com>";
   rongcuid = "Rongcui Dong <rongcuid@outlook.com>";
-  ronny = "Ronny Pfannschmidt <nixos@ronnypfannschmidt.de>";
   rszibele = "Richard Szibele <richard@szibele.com>";
   rtreffer = "Rene Treffer <treffer+nixos@measite.de>";
   rushmorem = "Rushmore Mushambi <rushmore@webenchanter.com>";
diff --git a/pkgs/tools/security/enpass/default.nix b/pkgs/tools/security/enpass/default.nix
index 257af4645f68..449a6911a150 100644
--- a/pkgs/tools/security/enpass/default.nix
+++ b/pkgs/tools/security/enpass/default.nix
@@ -53,7 +53,6 @@ let
     meta = {
       description = "a well known password manager";
       homepage = https://www.enpass.io/;
-      maintainer = lib.maintainers.ronny;
       license = lib.licenses.unfree;
       platforms = lib.platforms.linux;
     };
