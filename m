From: "Markus Kowalewski" <markus.kowalewski.uu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] gpredict: fixed a typo, which prevented build
Date: Fri, 08 Dec 2017 04:44:06 +0000
Message-ID: <32436.patch.b0f4c623c342@nixpkgs.nixlore.dev>
In-Reply-To: <32436@nixpkgs.nixlore.dev>
References: <32436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32436/commits/b0f4c623c342c3c30b6679f46d096921f3136ecd
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/astronomy/gpredict/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/astronomy/gpredict/default.nix b/pkgs/applications/science/astronomy/gpredict/default.nix
index 568fc0f832dc..e82068f6e0c7 100644
--- a/pkgs/applications/science/astronomy/gpredict/default.nix
+++ b/pkgs/applications/science/astronomy/gpredict/default.nix
@@ -25,7 +25,7 @@ in
         well. Gpredict uses the SGP4/SDP4 algorithms, which are compatible with the
         NORAD Keplerian elements.
       '';
-      license = lincences.gpl2;
+      license = lincenses.gpl2;
       platforms = platforms.linux;
       homepage = "https://sourceforge.net/projects/gpredict/";
       maintainers = maintainers.markuskowa;
