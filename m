From: "cdyson37" <charlie@charliedyson.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python-docs: typo
Date: Tue, 23 Apr 2019 09:42:47 +0000
Message-ID: <60080.patch.6ea4aa481dc1@nixpkgs.nixlore.dev>
In-Reply-To: <60080@nixpkgs.nixlore.dev>
References: <60080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60080/commits/6ea4aa481dc10bcb3653780f0a900a7406dbf6e4
X-GitHub-Login: cdyson37
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/python.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index e4509276f5f8..6b59b767652a 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -510,7 +510,7 @@ Each interpreter has the following attributes:
 ### Building packages and applications
 
 Python libraries and applications that use `setuptools` or
-`distutils` are typically build with respectively the `buildPythonPackage` and
+`distutils` are typically built with respectively the `buildPythonPackage` and
 `buildPythonApplication` functions. These two functions also support installing a `wheel`.
 
 All Python packages reside in `pkgs/top-level/python-packages.nix` and all
