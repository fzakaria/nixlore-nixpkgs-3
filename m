From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pgbadger: add kamadorueda to maintainers
Date: Wed, 30 Dec 2026 06:41:14 +0000
Message-ID: <609312.patch.a38ce1d31a8e@nixpkgs.nixlore.dev>
In-Reply-To: <609312@nixpkgs.nixlore.dev>
References: <609312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609312/commits/a38ce1d31a8ee773b4e888b036fc5c8729411aea
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (model: Claude Sonnet 5.6)
---
 pkgs/by-name/pg/pgbadger/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pg/pgbadger/package.nix b/pkgs/by-name/pg/pgbadger/package.nix
index 4a44e447824f..5d116ea3eb6a 100644
--- a/pkgs/by-name/pg/pgbadger/package.nix
+++ b/pkgs/by-name/pg/pgbadger/package.nix
@@ -53,6 +53,7 @@ perlPackages.buildPerlPackage rec {
     description = "Fast PostgreSQL Log Analyzer";
     changelog = "https://github.com/darold/pgbadger/raw/v${version}/ChangeLog";
     license = lib.licenses.postgresql;
+    maintainers = with lib.maintainers; [ kamadorueda ];
     mainProgram = "pgbadger";
   };
 }
