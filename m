From: "zibao" <zibaone@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] kodiPackages.sendtokodi: 0.10.0 -> 0.10.3
Date: Tue, 06 Oct 2026 18:47:13 +0000
Message-ID: <570970.patch.1755f557342a@nixpkgs.nixlore.dev>
In-Reply-To: <570970@nixpkgs.nixlore.dev>
References: <570970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570970/commits/1755f557342a5b9659a8ed9c45d451c26722388b
X-GitHub-Login: zibaone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261006184713.22owlrTpTjuIjT93poyb7k_bAQMgC3iyJlHwFp1uAA8@z>

Three upstream patch releases since 0.10.0: Deno fixes (including Android), faster startup, a YouTube 403 retry fix, and optional SponsorBlock support (disabled by default). No new runtime dependencies.

Assisted-by: Hermes Agent (DeepSeek V4.1 Flash)
---
 pkgs/applications/video/kodi/addons/sendtokodi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/kodi/addons/sendtokodi/default.nix b/pkgs/applications/video/kodi/addons/sendtokodi/default.nix
index cd5fc5ee8cbf..f000ccb323a4 100644
--- a/pkgs/applications/video/kodi/addons/sendtokodi/default.nix
+++ b/pkgs/applications/video/kodi/addons/sendtokodi/default.nix
@@ -42,13 +42,13 @@ in
 buildKodiAddon rec {
   pname = "sendtokodi";
   namespace = "plugin.video.sendtokodi";
-  version = "0.10.0";
+  version = "0.10.3";
 
   src = fetchFromGitHub {
     owner = "firsttris";
     repo = "plugin.video.sendtokodi";
     tag = "v${version}";
-    hash = "sha256-+xEso7Na+ffo/tdZc33/3UKGk+ZuN5yaPH2Se8CSr8w=";
+    hash = "sha256-LCXeAgQ53FeNn5Z7iJJgDk4EsIedCgOFkrGREPIhi1o=";
   };
 
   nativeBuildInputs = [ yq-go ];
