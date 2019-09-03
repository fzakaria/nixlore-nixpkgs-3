From: "SRGOM" <SRGOM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos.manual.installation.installing: nixos-hw
Date: Tue, 03 Sep 2019 06:42:11 +0000
Message-ID: <67985.patch.c17e66afe423@nixpkgs.nixlore.dev>
In-Reply-To: <67985@nixpkgs.nixlore.dev>
References: <67985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67985/commits/c17e66afe4231ac967d62ce898cafceef0f011d2
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed repo name gh:nixos/nixos-hardware
---
 nixos/doc/manual/installation/installing.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
index c85769722567..f1e1568c0349 100644
--- a/nixos/doc/manual/installation/installing.xml
+++ b/nixos/doc/manual/installation/installing.xml
@@ -393,7 +393,7 @@
      <filename>configuration.nix</filename> and will be overwritten by future
      invocations of <command>nixos-generate-config</command>; thus, you
      generally should not modify it.) Additionally, you may want to look at 
-     <link xlink:href="https://github.com/NixOS/nix-hardware">Hardware
+     <link xlink:href="https://github.com/NixOS/nixos-hardware">Hardware
      configuration for known-hardware</link> at this point or after
      installation.
       
