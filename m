From: "Michael Peyton Jones" <michaelpj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Overlays: fix some documentation nits
Date: Wed, 09 Aug 2017 18:30:33 +0000
Message-ID: <28082.patch.22517083f796@nixpkgs.nixlore.dev>
In-Reply-To: <28082@nixpkgs.nixlore.dev>
References: <28082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28082/commits/22517083f796edf3a2cd82be6a79e67bfd17cdfb
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/overlays.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/overlays.xml b/doc/overlays.xml
index 6d631071c345..ad31b90299e7 100644
--- a/doc/overlays.xml
+++ b/doc/overlays.xml
@@ -47,7 +47,7 @@ if multiple layers override the same package.</para>
 </orderedlist>
 </para>
 
-<para>For the second and third options overlays can be provided as files, 
+<para>For the second and third options, overlays are extracted from the given directory as files, 
 directories containing a <filename>default.nix</filename>, or symlinks to one of those.</para>
 
 <para>The last option provides a convenient way to install an overlay from a repository, 
