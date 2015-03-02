From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] fix manual
Date: Mon, 02 Mar 2015 08:17:20 +0000
Message-ID: <6626.patch.65157bfe9d23@nixpkgs.nixlore.dev>
In-Reply-To: <6626@nixpkgs.nixlore.dev>
References: <6626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6626/commits/65157bfe9d235ee7b3ef2030d099865ca53f7b66
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3d7ff07258fac0957fa9bba96f397aab211fd93b)
Signed-off-by: Domen Kožar <domen@dev.si>
---
 nixos/modules/config/users-groups.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index aee9bb7722a0..f585a2774799 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -385,13 +385,13 @@ in {
         according to <literal>users.extraUsers</literal>, but existing passwords
         will not be changed.
 
-        <warning>
+        <warning><para>
         If set to <literal>false</literal>, the contents of the user and
         group files will simply be replaced on system activation. This also
         holds for the user passwords; all changed
         passwords will be reset according to the
         <literal>users.extraUsers</literal> configuration on activation.
-        </warning>
+        </para></warning>
       '';
     };
 
