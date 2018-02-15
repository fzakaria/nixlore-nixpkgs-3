From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Make the commit message format a recommendation.
Date: Thu, 15 Feb 2018 17:55:29 +0000
Message-ID: <35012.patch.f10fbfc4b815@nixpkgs.nixlore.dev>
In-Reply-To: <35012@nixpkgs.nixlore.dev>
References: <35012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35012/commits/f10fbfc4b8155c81b43dc78954dc6fb133b6ba99
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Absent specific tooling that needs to parse them, it is a waste of
time to police commit messages.
---
 doc/submitting-changes.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/submitting-changes.xml b/doc/submitting-changes.xml
index f65b2898262e..ccb04b1b8787 100644
--- a/doc/submitting-changes.xml
+++ b/doc/submitting-changes.xml
@@ -59,7 +59,7 @@ $ git checkout -b 'fix/pkg-name-update'
 </listitem>
 
 <listitem>
-<para>Format the commit in a following way:</para>
+<para>It is recommended to format the commit in a following way:</para>
 <programlisting>
 (pkg-name | nixos/&lt;module>): (from -> to | init at version | refactor | etc)
 Additional information.
