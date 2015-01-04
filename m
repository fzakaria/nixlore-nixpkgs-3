From: "Khalid Jebbari" <khalid.jebbari@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix typo in recursive set example
Date: Sun, 04 Jan 2015 18:28:22 +0000
Message-ID: <5580.patch.b385d14b8153@nixpkgs.nixlore.dev>
In-Reply-To: <5580@nixpkgs.nixlore.dev>
References: <5580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5580/commits/b385d14b81535cf2540b1895d0bd11ce02cbaf21
X-GitHub-Login: DjebbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/configuration/summary.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/configuration/summary.xml b/nixos/doc/manual/configuration/summary.xml
index 9bb5e35e16bc..6ff0390c0ed3 100644
--- a/nixos/doc/manual/configuration/summary.xml
+++ b/nixos/doc/manual/configuration/summary.xml
@@ -60,7 +60,7 @@ manual</link> for the rest.</para>
         <entry>A nested set, equivalent to <literal>{ foo = { bar = 1; }; }</literal></entry>
       </row>
       <row>
-        <entry><literal>rec { x = "bla"; y = x + "bar"; }</literal></entry>
+        <entry><literal>rec { x = "foo"; y = x + "bar"; }</literal></entry>
         <entry>A recursive set, equivalent to <literal>{ x = "foo"; y = "foobar"; }</literal></entry>
       </row>
       <row>
