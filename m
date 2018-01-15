From: "Leon Schuermann" <leon.git@is.currently.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] sudo: fix typo
Date: Mon, 15 Jan 2018 16:53:01 +0000
Message-ID: <33905.patch.1f37640ff4c8@nixpkgs.nixlore.dev>
In-Reply-To: <33905@nixpkgs.nixlore.dev>
References: <33905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33905/commits/1f37640ff4c8bf19b86d6261025cd5b0d884216c
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/sudo.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/sudo.nix b/nixos/modules/security/sudo.nix
index 1dac958038a5..30d14f68b2fa 100644
--- a/nixos/modules/security/sudo.nix
+++ b/nixos/modules/security/sudo.nix
@@ -65,7 +65,7 @@ in
 
     security.sudo.extraRules = mkOption {
       description = ''
-        Define specifc rules to be in the <filename>sudoers</filename> file.
+        Define specific rules to be in the <filename>sudoers</filename> file.
       '';
       default = [];
       example = [
