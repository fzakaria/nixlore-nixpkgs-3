From: "Markus Kowalewski" <markus.kowalewski.uu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] fixed a typo, which prevented build
Date: Fri, 08 Dec 2017 04:44:07 +0000
Message-ID: <32436.patch.d9f02811c2a5@nixpkgs.nixlore.dev>
In-Reply-To: <32436@nixpkgs.nixlore.dev>
References: <32436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32436/commits/d9f02811c2a530be4907591c3e9c70d3642c8d32
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/astronomy/gpredict/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/astronomy/gpredict/default.nix b/pkgs/applications/science/astronomy/gpredict/default.nix
index e82068f6e0c7..58a2f1c25620 100644
--- a/pkgs/applications/science/astronomy/gpredict/default.nix
+++ b/pkgs/applications/science/astronomy/gpredict/default.nix
@@ -25,7 +25,7 @@ in
         well. Gpredict uses the SGP4/SDP4 algorithms, which are compatible with the
         NORAD Keplerian elements.
       '';
-      license = lincenses.gpl2;
+      license = licenses.gpl2;
       platforms = platforms.linux;
       homepage = "https://sourceforge.net/projects/gpredict/";
       maintainers = maintainers.markuskowa;
