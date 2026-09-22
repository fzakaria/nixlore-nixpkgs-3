From: "Eric Wolf" <robo-eric@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/tests/fail2ban: add Deric-W to maintainers
Date: Tue, 22 Sep 2026 08:07:19 +0000
Message-ID: <565770.patch.450a5d872c32@nixpkgs.nixlore.dev>
In-Reply-To: <565770@nixpkgs.nixlore.dev>
References: <565770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565770/commits/450a5d872c32c1b486f0aa9e0f34c589b218833d
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/fail2ban.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/fail2ban.nix b/nixos/tests/fail2ban.nix
index 6ba85c2be3fc..148a0eab8345 100644
--- a/nixos/tests/fail2ban.nix
+++ b/nixos/tests/fail2ban.nix
@@ -2,6 +2,8 @@
 {
   name = "fail2ban";
 
+  meta.maintainers = pkgs.fail2ban.meta.maintainers;
+
   nodes.machine = { ... }: {
     services.fail2ban = {
       enable = true;
