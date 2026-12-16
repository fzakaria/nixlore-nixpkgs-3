From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] obs-studio: add mistyttm to maintainers
Date: Wed, 16 Dec 2026 06:31:36 +0000
Message-ID: <603079.patch.1fce2da74d44@nixpkgs.nixlore.dev>
In-Reply-To: <603079@nixpkgs.nixlore.dev>
References: <603079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603079/commits/1fce2da74d4484b0bd484670d0232ba6dee485df
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obs-studio/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ob/obs-studio/package.nix b/pkgs/by-name/ob/obs-studio/package.nix
index e48c72396122..3483369152c7 100644
--- a/pkgs/by-name/ob/obs-studio/package.nix
+++ b/pkgs/by-name/ob/obs-studio/package.nix
@@ -373,6 +373,7 @@ stdenv.mkDerivation (finalAttrs: {
       materus
       fpletz
       moeleak
+      mistyttm
     ];
     teams = with lib.teams; [ obs ];
     license = with lib.licenses; [ gpl2Plus ] ++ optional withFdk fraunhofer-fdk;
