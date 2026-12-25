From: "9R" <git@9-r.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-component.hochwasserportal: 1.0.11 -> 2.1.0
Date: Fri, 25 Dec 2026 08:03:30 +0000
Message-ID: <607143.patch.25c0da768307@nixpkgs.nixlore.dev>
In-Reply-To: <607143@nixpkgs.nixlore.dev>
References: <607143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607143/commits/25c0da768307f4a38696ee5a03aea21e9bcfc5b3
X-GitHub-Login: 9R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

release notes: https://github.com/stephan192/hochwasserportal/releases/tag/v2.0.0
               https://github.com/stephan192/hochwasserportal/releases/tag/v2.1.0
---
 .../custom-components/hochwasserportal/package.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/hochwasserportal/package.nix b/pkgs/servers/home-assistant/custom-components/hochwasserportal/package.nix
index d039c0af59b5..0b6bff1131da 100644
--- a/pkgs/servers/home-assistant/custom-components/hochwasserportal/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/hochwasserportal/package.nix
@@ -11,13 +11,13 @@
 buildHomeAssistantComponent rec {
   owner = "stephan192";
   domain = "hochwasserportal";
-  version = "1.0.11";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "stephan192";
     repo = "hochwasserportal";
     tag = "v${version}";
-    hash = "sha256-WNWNYnlTPPljccol1/rsU5YTSZtO/v16yUN6a9kE6RU=";
+    hash = "sha256-zDY71bLi5hIUD1ZHy/jEHZxafatFlmlAC/UHf8cbcQI=";
   };
 
   dependencies = [
