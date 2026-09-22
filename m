From: "Eric Wolf" <robo-eric@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/fail2ban: add Deric-W to maintainers
Date: Tue, 22 Sep 2026 08:07:18 +0000
Message-ID: <565770.patch.4b1b476a9151@nixpkgs.nixlore.dev>
In-Reply-To: <565770@nixpkgs.nixlore.dev>
References: <565770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565770/commits/4b1b476a9151366d58299e488e274e6296019dd0
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/fail2ban.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
index a980992623c0..d8abfce8ec27 100644
--- a/nixos/modules/services/security/fail2ban.nix
+++ b/nixos/modules/services/security/fail2ban.nix
@@ -100,6 +100,8 @@ in
     )
   ];
 
+  meta.maintainers = pkgs.fail2ban.meta.maintainers;
+
   ###### interface
 
   options = {
