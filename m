From: "Eelco Dolstra" <edolstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/39] flake.nix: Add note
Date: Mon, 16 Sep 2019 13:11:50 +0000
Message-ID: <68897.patch.a1fa9e65cab8@nixpkgs.nixlore.dev>
In-Reply-To: <68897@nixpkgs.nixlore.dev>
References: <68897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68897/commits/a1fa9e65cab889c4f45e5966d25e45639fc3381b
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/flake.nix b/flake.nix
index 197b6e2056ec..a6828c98fb51 100644
--- a/flake.nix
+++ b/flake.nix
@@ -1,3 +1,5 @@
+# Experimental flake interface to Nixpkgs.
+# See https://github.com/NixOS/rfcs/pull/49 for details.
 {
   edition = 201909;
 
