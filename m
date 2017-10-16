From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/30] opensc: update XML paths
Date: Mon, 16 Oct 2017 00:44:01 +0000
Message-ID: <30457.patch.697003b92a4d@nixpkgs.nixlore.dev>
In-Reply-To: <30457@nixpkgs.nixlore.dev>
References: <30457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30457/commits/697003b92a4dddbf58952c28a103cc9c9e41f59d
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/opensc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/opensc/default.nix b/pkgs/tools/security/opensc/default.nix
index ce310eec5aed..56f8ab55e8c8 100644
--- a/pkgs/tools/security/opensc/default.nix
+++ b/pkgs/tools/security/opensc/default.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
     "--enable-doc"
     "--localstatedir=/var"
     "--sysconfdir=/etc"
-    "--with-xsl-stylesheetsdir=${docbook_xsl}/xml/xsl/docbook"
+    "--with-xsl-stylesheetsdir=${docbook_xsl}/share/xml/docbook-xsl"
     "--with-pcsc-provider=${pcsclite}/lib/libpcsclite.so"
   ];
 
