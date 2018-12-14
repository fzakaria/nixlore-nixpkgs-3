From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] git-annex: update sha256 hash for new version 7.20181205
Date: Fri, 14 Dec 2018 00:37:50 +0000
Message-ID: <51971.patch.6c3afdf05b43@nixpkgs.nixlore.dev>
In-Reply-To: <51971@nixpkgs.nixlore.dev>
References: <51971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51971/commits/6c3afdf05b43434fe6a9dd23acce92d03168b662
X-GitHub-Login: TikhonJelvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index b0d307244385..1d7e2e66b5ff 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -86,7 +86,7 @@ self: super: {
       name = "git-annex-${super.git-annex.version}-src";
       url = "git://git-annex.branchable.com/";
       rev = "refs/tags/" + super.git-annex.version;
-      sha256 = "0f0pp0d5q4122cjh4j7iasnjh234fmkvlwgb3f49087cg8rr2czh";
+      sha256 = "0iav8l9k7q4n7cs04mqss7z9vxjqz6p4avg30r5wmxxgxfnm626s";
     };
   }).override {
     dbus = if pkgs.stdenv.isLinux then self.dbus else null;
