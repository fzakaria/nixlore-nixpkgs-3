From: "Sarah Zhang" <sarah.s.zhang@vanderbilt.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fixed typo
Date: Mon, 10 Feb 2020 23:48:41 +0000
Message-ID: <79783.patch.328ca0f1b84e@nixpkgs.nixlore.dev>
In-Reply-To: <79783@nixpkgs.nixlore.dev>
References: <79783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79783/commits/328ca0f1b84ec88d712f1e0d9bc21c27d684f92e
X-GitHub-Login: sarah-s-zhang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/nixos-container/nixos-container.pl | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/virtualization/nixos-container/nixos-container.pl b/pkgs/tools/virtualization/nixos-container/nixos-container.pl
index 727c0333b275..0ba0d5546a09 100755
--- a/pkgs/tools/virtualization/nixos-container/nixos-container.pl
+++ b/pkgs/tools/virtualization/nixos-container/nixos-container.pl
@@ -90,7 +90,7 @@ my $action = $ARGV[0] or die "$0: no action specified\n";
 
 if (defined $configFile and defined $extraConfig) {
     die "--config and --config-file are mutually incompatible. " .
-        "Please define on or the other, but not both";
+        "Please define one or the other, but not both";
 }
 
 if (defined $flake && $flake =~ /^(.*)#([^#"]+)$/) {
