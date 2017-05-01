From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swift: Fix sha256, I think upstream moved the release tag?
Date: Mon, 01 May 2017 18:57:47 +0000
Message-ID: <25403.patch.cb026b1b6561@nixpkgs.nixlore.dev>
In-Reply-To: <25403@nixpkgs.nixlore.dev>
References: <25403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25403/commits/cb026b1b656149cc1e4409b9bd271ea68fce74e6
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this happens again we can target the particular commit
but hopefully it's a one-time thing.
---
 pkgs/development/compilers/swift/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/swift/default.nix b/pkgs/development/compilers/swift/default.nix
index 1d486eda221a..4b918c9e32a9 100644
--- a/pkgs/development/compilers/swift/default.nix
+++ b/pkgs/development/compilers/swift/default.nix
@@ -93,7 +93,7 @@ sources = {
     };
     swift = fetch {
       repo = "swift";
-      sha256 = "01vjvk33bvg52rx7bmhckqv8lhyrij6qf6ih85palqdr7gg868ph";
+      sha256 = "0879jlv37lmxc1apzi53xn033y72548i86r7fzwr0g52124q5gry";
     };
   };
 
