From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] Fix release notes
Date: Tue, 10 Mar 2015 04:56:40 +0000
Message-ID: <6736.patch.dc18915ce8d6@nixpkgs.nixlore.dev>
In-Reply-To: <6736@nixpkgs.nixlore.dev>
References: <6736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6736/commits/dc18915ce8d6825dc7bbd246624f256caf1e921f
X-GitHub-Login: robinbb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f637e27138d4af7769650a929f203ae87eb9c1ca)
---
 nixos/doc/manual/release-notes/rl-1412.xml | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-1412.xml b/nixos/doc/manual/release-notes/rl-1412.xml
index 7249317a0c74..36ae48af7592 100644
--- a/nixos/doc/manual/release-notes/rl-1412.xml
+++ b/nixos/doc/manual/release-notes/rl-1412.xml
@@ -112,9 +112,9 @@ xlink:href="http://httpd.apache.org/docs/2.4/upgrading.html">Apache’s
 documentation</link> for details. If you wish to continue to use
 httpd 2.2, add the following line to your NixOS configuration:
 
-rogramlisting>
-rvices.httpd.package = pkgs.apacheHttpd_2_2;
-programlisting>
+<programlisting>
+services.httpd.package = pkgs.apacheHttpd_2_2;
+</programlisting>
 
 </para></listitem>
 
