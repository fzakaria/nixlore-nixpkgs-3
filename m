From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix xml validation error in NixOS releases documentation
Date: Fri, 07 Oct 2016 20:50:57 +0000
Message-ID: <19340.patch.8c053633dfbe@nixpkgs.nixlore.dev>
In-Reply-To: <19340@nixpkgs.nixlore.dev>
References: <19340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19340/commits/8c053633dfbec48e73114429d392fc35db6b516e
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/development/releases.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 mode change 100644 => 100755 nixos/doc/manual/development/releases.xml

diff --git a/nixos/doc/manual/development/releases.xml b/nixos/doc/manual/development/releases.xml
old mode 100644
new mode 100755
index 5865dd1aa824..01c3dbc22f16
--- a/nixos/doc/manual/development/releases.xml
+++ b/nixos/doc/manual/development/releases.xml
@@ -100,7 +100,7 @@
       <listitem>
         <para>
           Use https://lwn.net/Vulnerabilities/ and 
-          <link xlink:href="https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=vulnerabilities&type=Issues">triage vulnerabilities in an issue</link>.
+          <link xlink:href="https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&amp;q=vulnerabilities&amp;type=Issues">triage vulnerabilities in an issue</link>.
         </para>
       </listitem>
       <listitem>
