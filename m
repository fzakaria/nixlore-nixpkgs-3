From: "Scott W. Dunlop" <swdunlop@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nats-streaming-server: 0.11.0 -> 0.11.2
Date: Thu, 17 Jan 2019 00:59:03 +0000
Message-ID: <54134.patch.1d274ad6841c@nixpkgs.nixlore.dev>
In-Reply-To: <54134@nixpkgs.nixlore.dev>
References: <54134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54134/commits/1d274ad6841c46d7dd15f8df838bef469485a463
X-GitHub-Login: swdunlop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nats-streaming-server/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nats-streaming-server/default.nix b/pkgs/servers/nats-streaming-server/default.nix
index 8270fa398214..cc73b2e1f6f2 100644
--- a/pkgs/servers/nats-streaming-server/default.nix
+++ b/pkgs/servers/nats-streaming-server/default.nix
@@ -4,7 +4,7 @@ with lib;
 
 buildGoPackage rec {
   name = "nats-streaming-server-${version}";
-  version = "0.11.0";
+  version = "0.11.2";
   rev = "v${version}";
 
   goPackagePath = "github.com/nats-io/nats-streaming-server";
@@ -13,7 +13,7 @@ buildGoPackage rec {
     inherit rev;
     owner = "nats-io";
     repo = "nats-streaming-server";
-	sha256 = "0skkx3f7dpbf6nqpsbsk8ssn8hl55s9k76a5y5ksyqar5bdxvds5";
+    sha256 = "1jd9c5yw3xxp5hln1g8w48l4cslhxbv0k2af47g6pya09kwknqkq";
   };
 
   meta = {
