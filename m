From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] fixup! fail2ban-dashboard: init at 0.14.1
Date: Thu, 31 Jul 2025 08:49:36 +0000
Message-ID: <429780.patch.43f9cd880899@nixpkgs.nixlore.dev>
In-Reply-To: <429780@nixpkgs.nixlore.dev>
References: <429780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429780/commits/43f9cd88089969c71200355304c0b6f4fcbfec8b
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fail2ban-dashboard/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fa/fail2ban-dashboard/package.nix b/pkgs/by-name/fa/fail2ban-dashboard/package.nix
index 80ba52a09411..bd233ce15cb9 100644
--- a/pkgs/by-name/fa/fail2ban-dashboard/package.nix
+++ b/pkgs/by-name/fa/fail2ban-dashboard/package.nix
@@ -8,6 +8,7 @@
 buildGo127Module rec {
   pname = "fail2ban-dashboard";
   version = "0.14.1";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "webishdev";
