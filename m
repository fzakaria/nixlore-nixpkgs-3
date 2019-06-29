From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] fixup! plemora: init at 1.0.0
Date: Sat, 29 Jun 2019 19:36:23 +0000
Message-ID: <63930.patch.f9fa78199a4c@nixpkgs.nixlore.dev>
In-Reply-To: <63930@nixpkgs.nixlore.dev>
References: <63930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63930/commits/f9fa78199a4cb715a5e4d0289705793b39362892
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/plemora/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/web-apps/plemora/default.nix b/pkgs/servers/web-apps/plemora/default.nix
index 9ac8de116cb4..a0d805cc028e 100644
--- a/pkgs/servers/web-apps/plemora/default.nix
+++ b/pkgs/servers/web-apps/plemora/default.nix
@@ -7,7 +7,7 @@ buildMix rec {
   src = fetchgit {
     url = "https://git.pleroma.social/pleroma/pleroma/";
     rev = "v${version}";
-    sha256 = "811263f061ba677bda3e0d7f8884730eb51c14d7bc6526647c46cce659f1b054";
+    sha256 = "0bgdzbl7jd9lk7amnadpwy2fsqchz2vls3qymllgl917gn6a7r2j";
   };
 
   meta = with lib; {
