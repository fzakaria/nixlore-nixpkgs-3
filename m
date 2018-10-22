From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.sievelib: fix indent
Date: Mon, 22 Oct 2018 09:55:55 +0000
Message-ID: <48817.patch.a79b864b38e4@nixpkgs.nixlore.dev>
In-Reply-To: <48817@nixpkgs.nixlore.dev>
References: <48817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48817/commits/a79b864b38e46cef88f6f7514ef079fd9107144d
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sievelib/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sievelib/default.nix b/pkgs/development/python-modules/sievelib/default.nix
index 1741c83996f8..d579f3ef7445 100644
--- a/pkgs/development/python-modules/sievelib/default.nix
+++ b/pkgs/development/python-modules/sievelib/default.nix
@@ -36,6 +36,6 @@ buildPythonPackage rec {
        * Date and Index (RFC 5260)
        * Vacation (RFC 5230)
        * Imap4flags (RFC 5232)
-'';
+    '';
   };
 }
