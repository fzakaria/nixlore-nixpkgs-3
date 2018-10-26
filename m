From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] nixpkgs docs: Clarify zipAttrsWithNames's docs
Date: Fri, 26 Oct 2018 14:12:28 +0000
Message-ID: <49154.patch.66ce692e62bb@nixpkgs.nixlore.dev>
In-Reply-To: <49154@nixpkgs.nixlore.dev>
References: <49154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49154/commits/66ce692e62bb030fdbe868cef833de6105d5499c
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4edb31882c9830d947202542a13bdb0ede17e782)
---
 doc/functions/library/attrsets.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/functions/library/attrsets.xml b/doc/functions/library/attrsets.xml
index b49ccaf739ac..fe44dfe4f8e6 100644
--- a/doc/functions/library/attrsets.xml
+++ b/doc/functions/library/attrsets.xml
@@ -1364,7 +1364,7 @@ lib.attrsets.optionalAttrs false { my = "set"; }
 
   <para>
    Merge sets of attributes and use the function <varname>f</varname> to merge
-   attribute values.
+   attribute values where the attribute name is in <varname>names</varname>.
   </para>
 
   <variablelist>
