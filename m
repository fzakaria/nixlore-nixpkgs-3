From: "saggzz" <paul.bajorat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/21] Update python_gettingStarted.md
Date: Tue, 31 Dec 2019 13:06:19 +0000
Message-ID: <76734.patch.0eeb405231ca@nixpkgs.nixlore.dev>
In-Reply-To: <76734@nixpkgs.nixlore.dev>
References: <76734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76734/commits/0eeb405231ca5eb87fade8e7776d50c73200b3d4
X-GitHub-Login: joriatyBen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/python_gettingStarted.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/doc/languages-frameworks/python_gettingStarted.md b/doc/languages-frameworks/python_gettingStarted.md
index 8a370701264c..bc4a6c5985c8 100644
--- a/doc/languages-frameworks/python_gettingStarted.md
+++ b/doc/languages-frameworks/python_gettingStarted.md
@@ -1,3 +1,5 @@
+This is a result from python.section.md and it has a lack of full explanation. For me its kinda reminder how to start. 
+
 1. Global installation of Python in `configuration.nix` in `environment.systemPackages` with e.g. `(python36.withPackages(ps: with ps; [ numpy ]))` here i chose python 3.6 any ohter version should work that way. 
 2. Create a nix expression like `python.nix` with all dependencies for Python: 
 
