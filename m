From: "Jaka Kranjc" <smgl@lynxlynx.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meta.xml: fixed small omission
Date: Sun, 24 Aug 2014 14:38:02 +0000
Message-ID: <3759.patch.de258456d8ad@nixpkgs.nixlore.dev>
In-Reply-To: <3759@nixpkgs.nixlore.dev>
References: <3759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3759/commits/de258456d8ad6a157c4924f4dd14a97886f9837a
X-GitHub-Login: lynxlynxlynx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/meta.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/meta.xml b/doc/meta.xml
index 3a6b0b105d2e..e91f94d15c24 100644
--- a/doc/meta.xml
+++ b/doc/meta.xml
@@ -27,7 +27,7 @@ meta = {
 
 <para>Meta-attributes are not passed to the builder of the package.
 Thus, a change to a meta-attribute doesn’t trigger a recompilation of
-the package.  The value of a meta-attribute must a string.</para>
+the package.  The value of a meta-attribute must be a string.</para>
 
 <para>The meta-attributes of a package can be queried from the
 command-line using <command>nix-env</command>:
