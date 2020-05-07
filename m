From: "Kirill Elagin" <kirelagin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] postgresql: Fix formatting in option description
Date: Thu, 07 May 2020 21:21:21 +0000
Message-ID: <87219.patch.084bd32bad62@nixpkgs.nixlore.dev>
In-Reply-To: <87219@nixpkgs.nixlore.dev>
References: <87219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87219/commits/084bd32bad6223882d8f13b48a83b96e8c6a151f
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Mario Rodas <marsam@users.noreply.github.com>
---
 nixos/modules/services/databases/postgresql.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index 269510036a6d..a65872de2a76 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -199,7 +199,7 @@ in
         example = "%m [%p] ";
         description = ''
           A printf-style string that is output at the beginning of each log line.
-          Upstream default is '%m [%p] ', i.e. it includes the timestamp. We do
+          Upstream default is <literal>'%m [%p] '</literal>, i.e. it includes the timestamp. We do
           not include the timestamp, because journal has it anyway.
         '';
       };
