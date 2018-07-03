From: "Gavin Rogers" <gavin.rogers@holo.host>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] Fix: Capitalisation of downloadPage
Date: Tue, 03 Jul 2018 20:00:33 +0000
Message-ID: <42937.patch.f59e6b4daff3@nixpkgs.nixlore.dev>
In-Reply-To: <42937@nixpkgs.nixlore.dev>
References: <42937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42937/commits/f59e6b4daff351cc2eb266bd366a7a5026a28ab0
X-GitHub-Login: gavinrogers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/holochain-go/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/holochain-go/default.nix b/pkgs/servers/holochain-go/default.nix
index b76c73e06f24..867ef1f1c2dc 100644
--- a/pkgs/servers/holochain-go/default.nix
+++ b/pkgs/servers/holochain-go/default.nix
@@ -21,7 +21,7 @@ buildGoPackage rec {
     description = "core implementation of validating DHT dApps in go";
     longDescription = "Holographic storage for distributed applications -- a validating monotonic DHT backed by authoritative hashchains for data provenance";
     homepage = "https://holochain.org/";
-    downloadpage = "https://developer.holochain.org/";
+    downloadPage = "https://developer.holochain.org/";
     license = stdenv.lib.licenses.gpl3;
     maintainers = with stdenv.lib.maintainers; [ gavin ];
     platforms = stdenv.lib.platforms.all;
