From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cockpit: update stale doc link to cockpit.conf
Date: Wed, 16 Dec 2026 20:21:52 +0000
Message-ID: <603393.patch.4c81f51d2d2b@nixpkgs.nixlore.dev>
In-Reply-To: <603393@nixpkgs.nixlore.dev>
References: <603393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603393/commits/4c81f51d2d2ba650a53bbdf5266430700d7f7e3f
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/cockpit.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/cockpit.nix b/nixos/modules/services/monitoring/cockpit.nix
index 39f03814bff9..826e8d2b4800 100644
--- a/nixos/modules/services/monitoring/cockpit.nix
+++ b/nixos/modules/services/monitoring/cockpit.nix
@@ -85,7 +85,7 @@ in
         description = ''
           Settings for cockpit that will be saved in /etc/cockpit/cockpit.conf.
 
-          See the [documentation](https://cockpit-project.org/guide/latest/cockpit.conf.5.html), that is also available with `man cockpit.conf.5` for details.
+          See the [documentation](https://docs.cockpit-project.org/cockpit-guide/latest/man/cockpit.conf.5.html), that is also available with `man cockpit.conf.5` for details.
         '';
       };
 
