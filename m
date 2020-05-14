From: "Oleksii Filonenko" <brightone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] jrnl: add cryptography to propagatedBuildInputs
Date: Thu, 14 May 2020 07:47:34 +0000
Message-ID: <87793.patch.aebefab9e7c3@nixpkgs.nixlore.dev>
In-Reply-To: <87793@nixpkgs.nixlore.dev>
References: <87793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87793/commits/aebefab9e7c3b821b7a98124a765b70774c1c327
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build on Darwin.

Co-authored-by: Gaelan <gbs@canishe.com>
---
 pkgs/applications/misc/jrnl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/jrnl/default.nix b/pkgs/applications/misc/jrnl/default.nix
index a98a89098723..dda716df2645 100644
--- a/pkgs/applications/misc/jrnl/default.nix
+++ b/pkgs/applications/misc/jrnl/default.nix
@@ -17,6 +17,7 @@ buildPythonApplication rec {
     ansiwrap
     asteval
     colorama
+    cryptography
     dateutil
     keyring
     parsedatetime
