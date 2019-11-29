From: "Ente" <ducksource@duckpond.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Add link to IFD wiki
Date: Fri, 29 Nov 2019 18:00:09 +0000
Message-ID: <74657.patch.c3f7cdb7cabc@nixpkgs.nixlore.dev>
In-Reply-To: <74657@nixpkgs.nixlore.dev>
References: <74657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74657/commits/c3f7cdb7cabcf1b39005e15b28b05e61acae5afe
X-GitHub-Login: Enteee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/rmapi/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/office/rmapi/default.nix b/pkgs/applications/office/rmapi/default.nix
index 6e6a2145be6c..f0d9b611ca94 100644
--- a/pkgs/applications/office/rmapi/default.nix
+++ b/pkgs/applications/office/rmapi/default.nix
@@ -16,7 +16,10 @@ in
 # import-from-derivation. For this reason, we have to manually copy the
 # two files into nixpkgs.
 # Reference:
-# * https://discourse.nixos.org/t/is-importing-a-derivation-from-another-repository-bad-practice/5016/4?u=enteee
+# * https://nixos.wiki/wiki/Import_From_Derivation
+# * https://discourse.nixos.org/t/is-importing-a-derivation-from-another-repository-bad-practice/5016/4
+#
+#
 #  callPackage "${repo}/derivation.nix" {
 
   callPackage ./derivation.nix {
