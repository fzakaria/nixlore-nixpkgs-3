From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnsproxy: 0.87.1 -> 0.87.2
Date: Tue, 29 Dec 2026 02:01:51 +0000
Message-ID: <608776.patch.6b0167361db6@nixpkgs.nixlore.dev>
In-Reply-To: <608776@nixpkgs.nixlore.dev>
References: <608776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608776/commits/6b0167361db6d31afcbd898e0c1af7eed7602a4f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnsproxy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dn/dnsproxy/package.nix b/pkgs/by-name/dn/dnsproxy/package.nix
index 5ad353578560..4c98bcc96395 100644
--- a/pkgs/by-name/dn/dnsproxy/package.nix
+++ b/pkgs/by-name/dn/dnsproxy/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "dnsproxy";
-  version = "0.87.1";
+  version = "0.87.2";
 
   src = fetchFromGitHub {
     owner = "AdguardTeam";
     repo = "dnsproxy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8kOdAMdR4vdxc/AL35E99vFZg9kNLGctLnh60Ixe7iM=";
+    hash = "sha256-hiU/tjP+mHJnsNlRLHwmrs4NriXBJm5ExIo898lOf74=";
   };
 
-  vendorHash = "sha256-RJTP+c90w/ZzoB9tJAdbNQ3C95jDqMw201KRAG31VL0=";
+  vendorHash = "sha256-vy3tV6wa8npWnYOhjNYi6gp00N65A1OXd27TycE0LOE=";
 
   ldflags = [
     "-s"
