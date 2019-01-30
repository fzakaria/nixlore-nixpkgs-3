From: "Duarte David" <deltaduartedavid@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beam-packages: add erlang_nox
Date: Wed, 30 Jan 2019 11:46:51 +0000
Message-ID: <54928.patch.fa7822980df2@nixpkgs.nixlore.dev>
In-Reply-To: <54928@nixpkgs.nixlore.dev>
References: <54928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54928/commits/fa7822980df28582b92b1f020f762f55acaea23e
X-GitHub-Login: DeltaEvo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/beam-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/beam-packages.nix b/pkgs/top-level/beam-packages.nix
index f05cf3d9290e..f5a5fc28b4a9 100644
--- a/pkgs/top-level/beam-packages.nix
+++ b/pkgs/top-level/beam-packages.nix
@@ -75,6 +75,7 @@ rec {
 
     # Packages built with default Erlang version.
     erlang = packagesWith interpreters.erlang;
+    erlang_nox = packagesWith interpreters.erlang_nox;
     erlangR18 = packagesWith interpreters.erlangR18;
     erlangR19 = packagesWith interpreters.erlangR19;
     erlangR20 = packagesWith interpreters.erlangR20;
