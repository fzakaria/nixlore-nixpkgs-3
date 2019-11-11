From: "DavHau" <42246742+DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] update contributors documentation for nix-review
Date: Mon, 11 Nov 2019 12:18:57 +0000
Message-ID: <73217.patch.b2879c49b110@nixpkgs.nixlore.dev>
In-Reply-To: <73217@nixpkgs.nixlore.dev>
References: <73217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73217/commits/b2879c49b11027010af56035e5a6a4dd87ccf310
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Useful for newcomers who want to do their review after committing and then stumbling across the PR checklist.
---
 doc/contributing/submitting-changes.xml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/doc/contributing/submitting-changes.xml b/doc/contributing/submitting-changes.xml
index f09711624117..6888a30669f8 100644
--- a/doc/contributing/submitting-changes.xml
+++ b/doc/contributing/submitting-changes.xml
@@ -305,6 +305,11 @@ Additional information.
     review uncommitted changes:
 <screen>nix-shell -p nix-review --run "nix-review wip"</screen>
    </para>
+
+   <para>
+    review changes from last commit:
+<screen>nix-shell -p nix-review --run "nix-review ref HEAD"</screen>
+   </para>
   </section>
 
   <section xml:id="submitting-changes-tested-execution">
