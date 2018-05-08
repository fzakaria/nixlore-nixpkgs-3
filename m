From: "Tom Burdick" <thomas.burdick@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add cassandra service to module-list.nix
Date: Tue, 08 May 2018 18:01:06 +0000
Message-ID: <40183.patch.a09d1b6215ae@nixpkgs.nixlore.dev>
In-Reply-To: <40183@nixpkgs.nixlore.dev>
References: <40183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40183/commits/a09d1b6215ae37336759081bae34b991b07d5923
X-GitHub-Login: teburd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 69df6f93a633..dd8c26aef468 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -189,6 +189,7 @@
   ./services/continuous-integration/jenkins/slave.nix
   ./services/databases/4store-endpoint.nix
   ./services/databases/4store.nix
+  ./services/databases/cassandra.nix
   ./services/databases/clickhouse.nix
   ./services/databases/couchdb.nix
   ./services/databases/firebird.nix
