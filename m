From: "Suwon Park" <35622998+sepiabrown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lack environment.systemPackages option in the example
Date: Sat, 29 Feb 2020 07:15:44 +0000
Message-ID: <81352.patch.a9363c34b653@nixpkgs.nixlore.dev>
In-Reply-To: <81352@nixpkgs.nixlore.dev>
References: <81352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81352/commits/a9363c34b65363a53f4d4a706cd63a4d370da2dc
X-GitHub-Login: sepiabrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lack environment.systemPackages option in the example which is used in the next paragraph to explain merging of the options defined by multiple modules.
---
 nixos/doc/manual/configuration/modularity.xml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/doc/manual/configuration/modularity.xml b/nixos/doc/manual/configuration/modularity.xml
index 7ad0ae80a48a..532a2c615e4d 100644
--- a/nixos/doc/manual/configuration/modularity.xml
+++ b/nixos/doc/manual/configuration/modularity.xml
@@ -36,6 +36,7 @@
 { <xref linkend="opt-services.xserver.enable"/> = true;
   <xref linkend="opt-services.xserver.displayManager.sddm.enable"/> = true;
   <xref linkend="opt-services.xserver.desktopManager.plasma5.enable"/> = true;
+  <xref linkend="opt-environment.systemPackages"/> = [ pkgs.vim ];
 }
 </programlisting>
   Note that both <filename>configuration.nix</filename> and
