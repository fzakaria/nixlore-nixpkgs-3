From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! Simplify contributing
Date: Sat, 09 Apr 2016 16:55:31 +0000
Message-ID: <14557.patch.3b33c3628a6d@nixpkgs.nixlore.dev>
In-Reply-To: <14557@nixpkgs.nixlore.dev>
References: <14557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14557/commits/3b33c3628a6d4f353435002c34183a72e81ff4f6
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/CONTRIBUTING.md | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/.github/CONTRIBUTING.md b/.github/CONTRIBUTING.md
index 9a7a55f8676f..fb8c6b53cb5d 100644
--- a/.github/CONTRIBUTING.md
+++ b/.github/CONTRIBUTING.md
@@ -23,7 +23,10 @@ under the terms of [COPYING](../COPYING), which is an MIT-like license.
   * hydra service: add bazBaz option
   * nginx service: refactor config generation
 
-* Don't put dots at the end of package descriptions.
+* `meta.description` should:
+  * Be capitalized
+  * Not start with the package name
+  * Not have a dot at the end
 
 See the nixpkgs manual for more details on how to [Submit changes to nixpkgs](http://hydra.nixos.org/job/nixpkgs/trunk/manual/latest/download-by-type/doc/manual#chap-submitting-changes).
 
