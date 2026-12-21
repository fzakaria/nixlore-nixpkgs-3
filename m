From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] pretalx: relax django-minify-html constraint
Date: Mon, 21 Dec 2026 21:33:44 +0000
Message-ID: <605723.patch.4cfe6297594a@nixpkgs.nixlore.dev>
In-Reply-To: <605723@nixpkgs.nixlore.dev>
References: <605723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605723/commits/4cfe6297594ab361f51a8d3ac099cec07cc6598e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pretalx/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pr/pretalx/package.nix b/pkgs/by-name/pr/pretalx/package.nix
index 783768d5464f..cd0ab19ce40a 100644
--- a/pkgs/by-name/pr/pretalx/package.nix
+++ b/pkgs/by-name/pr/pretalx/package.nix
@@ -83,6 +83,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     "django-formset-js-improved"
     "django-formtools"
     "django-i18nfield"
+    "django-minify-html"
     "django-scopes"
     "djangorestframework"
     "markdown"
