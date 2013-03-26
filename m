From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/41] Fix typo
Date: Tue, 26 Mar 2013 01:51:29 +0000
Message-ID: <412.patch.837e618b4d7c@nixpkgs.nixlore.dev>
In-Reply-To: <412@nixpkgs.nixlore.dev>
References: <412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412/commits/837e618b4d7c786c03ad89b61a4dd2a43495f32d
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to @ocharles for pointing it out.

Signed-off-by: Shea Levy <shea@shealevy.com>
---
 doc/package-notes.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/package-notes.xml b/doc/package-notes.xml
index f0e3a408a3fc..a4a791909527 100644
--- a/doc/package-notes.xml
+++ b/doc/package-notes.xml
@@ -33,7 +33,7 @@ extra options to be concatenated to the kernel configuration file
 is or isn’t enabled.  This is used in NixOS to implement
 kernel-specific behaviour.  For instance, if the kernel has the
 <varname>efiBootStub</varname> feature (i.e. the kernel is an EFI
-application), then NixOS be installed on efi machines.
+application), then NixOS can be installed on efi machines.
 
 </para>
 
