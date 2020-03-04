From: "Your Name" <you@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant: 0.104.3 -> 0.106.5
Date: Wed, 04 Mar 2020 10:40:32 +0000
Message-ID: <81711.patch.5c12da630827@nixpkgs.nixlore.dev>
In-Reply-To: <81711@nixpkgs.nixlore.dev>
References: <81711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81711/commits/5c12da6308276f76f6688e070b0dc23e603a0e92
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 9f7b3fed4a56..9179e6e138d8 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -67,7 +67,7 @@ let
   extraBuildInputs = extraPackages py.pkgs;
 
   # Don't forget to run parse-requirements.py after updating
-  hassVersion = "0.106.1";
+  hassVersion = "0.106.5";
 
 in with py.pkgs; buildPythonApplication rec {
   pname = "homeassistant";
@@ -84,7 +84,7 @@ in with py.pkgs; buildPythonApplication rec {
     owner = "home-assistant";
     repo = "home-assistant";
     rev = version;
-    sha256 = "0i261hzjfhqnq7j8dwsnj2h2vmr4vnxkvk2ff910am1knzni3a2z";
+    sha256 = "1hddgnyxz0kcjlc40523kchd9bvc4fgvmarp1mqcy9lfijnr0fff";
   };
 
   propagatedBuildInputs = [
