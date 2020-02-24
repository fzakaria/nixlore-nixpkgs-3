From: "leigh-perry" <lperry.breakpoint@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix wrong sha
Date: Mon, 24 Feb 2020 00:22:55 +0000
Message-ID: <80923.patch.5c056825d4ef@nixpkgs.nixlore.dev>
In-Reply-To: <80923@nixpkgs.nixlore.dev>
References: <80923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80923/commits/5c056825d4efe23b5abea46dd8dac75a1c4a262f
X-GitHub-Login: leigh-perry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/google-cloud-sdk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/google-cloud-sdk/default.nix b/pkgs/tools/admin/google-cloud-sdk/default.nix
index 25567cb24420..95878ef09ab6 100644
--- a/pkgs/tools/admin/google-cloud-sdk/default.nix
+++ b/pkgs/tools/admin/google-cloud-sdk/default.nix
@@ -21,7 +21,7 @@ let
   sources = name: system: {
     x86_64-darwin = {
       url = "${baseUrl}/${name}-darwin-x86_64.tar.gz";
-      sha256 = "10h0khh8npj2j5f7h3z86h46zbb1skbfs74firssich6jk7rx6km";
+      sha256 = "0hg4823dlnf9ahqh9dr05wsi6cdxn9mbwhg65jng3d2aws3ski6r";
     };
 
     x86_64-linux = {
