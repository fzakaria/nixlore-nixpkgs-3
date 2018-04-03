From: "Andre Ramos" <andre.stylianos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc: fix instructions for nox-review usage
Date: Tue, 03 Apr 2018 11:05:05 +0000
Message-ID: <38380.patch.51c8e9ff5e37@nixpkgs.nixlore.dev>
In-Reply-To: <38380@nixpkgs.nixlore.dev>
References: <38380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38380/commits/51c8e9ff5e379cab3fad0884b910bfdc61007d93
X-GitHub-Login: andrestylianos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/submitting-changes.xml | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/submitting-changes.xml b/doc/submitting-changes.xml
index f65b2898262e..d3cf221c9b69 100644
--- a/doc/submitting-changes.xml
+++ b/doc/submitting-changes.xml
@@ -317,11 +317,11 @@ Additional information.
     </para>
     <para>
       review uncommitted changes:
-      <screen>nix-shell -p nox --run nox-review wip</screen>
+      <screen>nix-shell -p nox --run "nox-review wip"</screen>
     </para>
     <para>
       review changes from pull request number 12345:
-      <screen>nix-shell -p nox --run nox-review pr 12345</screen>
+      <screen>nix-shell -p nox --run "nox-review pr 12345"</screen>
     </para>
   </section>
   <section>
