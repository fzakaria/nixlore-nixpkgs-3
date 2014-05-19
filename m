From: "Kirill Elagin" <kirelagin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/3]_=E2=80=9CVariabl=E2=80=9D_is_such_a_difficult_word!?=
Date: Mon, 19 May 2014 09:19:03 +0000
Message-ID: <2692.patch.770a64326a45@nixpkgs.nixlore.dev>
In-Reply-To: <2692@nixpkgs.nixlore.dev>
References: <2692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2692/commits/770a64326a45013d182ae6eb7e33fef1216bd5bc
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/shells-environment.nix | 2 +-
 nixos/modules/config/system-environment.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
index db70b713bf75..e3ddf9e3c5fa 100644
--- a/nixos/modules/config/shells-environment.nix
+++ b/nixos/modules/config/shells-environment.nix
@@ -19,7 +19,7 @@ in
       default = {};
       description = ''
         A set of environment variables used in the global environment.
-        These variablles will be set on shell initialisation.
+        These variables will be set on shell initialisation.
         The value of each variable can be either a string or a list of
         strings.  The latter is concatenated, interspersed with colon
         characters.
diff --git a/nixos/modules/config/system-environment.nix b/nixos/modules/config/system-environment.nix
index 6457ac748b32..73edd6fa6e92 100644
--- a/nixos/modules/config/system-environment.nix
+++ b/nixos/modules/config/system-environment.nix
@@ -18,7 +18,7 @@ in
       default = {};
       description = ''
         A set of environment variables used in the global environment.
-        These varibales will be set by PAM.
+        These variables will be set by PAM.
         The value of each variable can be either a string or a list of
         strings.  The latter is concatenated, interspersed with colon
         characters.
