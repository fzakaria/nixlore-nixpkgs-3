From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] doc/functions/dockertools.xml: clarify that "Commands" means shell commands
Date: Tue, 13 Aug 2019 00:00:50 +0000
Message-ID: <66543.patch.abf82a18fb22@nixpkgs.nixlore.dev>
In-Reply-To: <66543@nixpkgs.nixlore.dev>
References: <66543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66543/commits/abf82a18fb22d4d2805f7d3985d484fbe133fb68
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Jon <jonringer@users.noreply.github.com>
---
 doc/functions/dockertools.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/functions/dockertools.xml b/doc/functions/dockertools.xml
index e2ea2f7b976b..a284182bb047 100644
--- a/doc/functions/dockertools.xml
+++ b/doc/functions/dockertools.xml
@@ -325,7 +325,7 @@ hello        latest   de2bf4786de6   About a minute ago   25.2MB
     </term>
     <listitem>
      <para>
-       Commands to run while building the final layer, without access
+       Shell commands to run while building the final layer, without access
        to most of the layer contents. Changes to this layer are "on top"
        of all the other layers, so can create additional directories
        and files.
