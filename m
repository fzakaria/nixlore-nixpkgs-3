From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] erlang: set default version to 29
Date: Thu, 17 Dec 2026 19:11:16 +0000
Message-ID: <603892.patch.d15b98f39b53@nixpkgs.nixlore.dev>
In-Reply-To: <603892@nixpkgs.nixlore.dev>
References: <603892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603892/commits/d15b98f39b53d67a237c2811a4ad651e53d128ce
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217191116.trk-sWoIlCwZO-qWxoFd_Dae_mmnlfld37-qFwJCWSI@z>

---
 pkgs/top-level/beam-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/beam-packages.nix b/pkgs/top-level/beam-packages.nix
index 47a3397f8273..0ced0336ca63 100644
--- a/pkgs/top-level/beam-packages.nix
+++ b/pkgs/top-level/beam-packages.nix
@@ -37,7 +37,7 @@ let
 in
 
 {
-  latestVersion = "erlang_28";
+  latestVersion = "erlang_29";
 
   # Each
   interpreters = {
