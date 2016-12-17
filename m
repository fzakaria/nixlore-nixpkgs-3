From: "Nicolas B. Pierron" <nicolas.b.pierron@nbp.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] Replace 'phases' by 'layers' in overlays documentation.
Date: Sat, 17 Dec 2016 19:42:31 +0000
Message-ID: <21243.patch.4eb8d9c99294@nixpkgs.nixlore.dev>
In-Reply-To: <21243@nixpkgs.nixlore.dev>
References: <21243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21243/commits/4eb8d9c99294b50107e306af11625071b93c4967
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/overlays.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/overlays.xml b/doc/overlays.xml
index abaa264addb7..4ad2764f33f9 100644
--- a/doc/overlays.xml
+++ b/doc/overlays.xml
@@ -5,7 +5,7 @@
 <title>Overlays</title>
 
 <para>This chapter describes how to extend and change Nixpkgs content using
-overlays.  Overlays are used to add phases in the fix-point used by Nixpkgs
+overlays.  Overlays are used to add layers in the fix-point used by Nixpkgs
 to bind the dependencies of all packages.</para>
 
 <!--============================================================-->
