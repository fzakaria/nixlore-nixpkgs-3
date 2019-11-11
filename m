From: "DavHau" <42246742+DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Apply suggestions from code review
Date: Mon, 11 Nov 2019 12:18:58 +0000
Message-ID: <73217.patch.a26ec49149ce@nixpkgs.nixlore.dev>
In-Reply-To: <73217@nixpkgs.nixlore.dev>
References: <73217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73217/commits/a26ec49149ce1bc4b2fea3fc205647faf4699ce9
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: markuskowa <markus.kowalewski@gmail.com>
---
 doc/contributing/submitting-changes.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/contributing/submitting-changes.xml b/doc/contributing/submitting-changes.xml
index 6888a30669f8..1e8312395f01 100644
--- a/doc/contributing/submitting-changes.xml
+++ b/doc/contributing/submitting-changes.xml
@@ -308,7 +308,7 @@ Additional information.
 
    <para>
     review changes from last commit:
-<screen>nix-shell -p nix-review --run "nix-review ref HEAD"</screen>
+<screen>nix-shell -p nix-review --run "nix-review rev HEAD"</screen>
    </para>
   </section>
 
