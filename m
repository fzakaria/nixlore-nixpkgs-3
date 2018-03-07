From: "phile314-fh" <phile314-fh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/mongodb: Code formatting
Date: Wed, 07 Mar 2018 14:49:19 +0000
Message-ID: <36421.patch.687faa69f9fd@nixpkgs.nixlore.dev>
In-Reply-To: <36421@nixpkgs.nixlore.dev>
References: <36421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36421/commits/687faa69f9fd43b6884e5a2d08c25624ceb85dab
X-GitHub-Login: phile314-fh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Lassulus <github@lassul.us>
---
 nixos/modules/services/databases/mongodb.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/databases/mongodb.nix b/nixos/modules/services/databases/mongodb.nix
index 4fbe887bad36..c458a1d648a0 100644
--- a/nixos/modules/services/databases/mongodb.nix
+++ b/nixos/modules/services/databases/mongodb.nix
@@ -65,6 +65,7 @@ in
         default = false;
         description = "Enable client authentication. Creates a default superuser with username root!";
       };
+      
       initialRootPassword = mkOption {
         type = types.nullOr types.string;
         default = null;
