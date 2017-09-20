From: "Raphael Das Gupta" <raphael.das.gupta@hsr.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xonsh: fix typo ("xnosh") in "enable" description
Date: Wed, 20 Sep 2017 22:52:57 +0000
Message-ID: <29618.patch.42d6e933d619@nixpkgs.nixlore.dev>
In-Reply-To: <29618@nixpkgs.nixlore.dev>
References: <29618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29618/commits/42d6e933d6190461ecd5b2be585008d9807a6258
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/xonsh.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/xonsh.nix b/nixos/modules/programs/xonsh.nix
index c0be2d8884b3..49cc4906e038 100644
--- a/nixos/modules/programs/xonsh.nix
+++ b/nixos/modules/programs/xonsh.nix
@@ -21,7 +21,7 @@ in
       enable = mkOption {
         default = false;
         description = ''
-          Whether to configure xnosh as an interactive shell.
+          Whether to configure xonsh as an interactive shell.
         '';
         type = types.bool;
       };
