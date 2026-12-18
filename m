From: "en" <54501296+2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] services/llama-cpp: Use the correct upstream default port 9931
Date: Fri, 18 Dec 2026 11:10:33 +0000
Message-ID: <604158.patch.53b3d920baaa@nixpkgs.nixlore.dev>
In-Reply-To: <604158@nixpkgs.nixlore.dev>
References: <604158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604158/commits/53b3d920baaae6f44fcc61e38a61844ee0516892
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/llama-cpp.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/llama-cpp.nix b/nixos/modules/services/misc/llama-cpp.nix
index 22071f819434..a8e13047f96d 100644
--- a/nixos/modules/services/misc/llama-cpp.nix
+++ b/nixos/modules/services/misc/llama-cpp.nix
@@ -59,7 +59,7 @@ in
 
             port = lib.mkOption {
               type = lib.types.port;
-              default = 8080;
+              default = 9931;
               example = 1337;
               description = ''
                 Port on which the server should listen on.
