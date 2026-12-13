From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libdvdcss: 1.5.0 -> 1.6.0
Date: Sun, 13 Dec 2026 03:26:13 +0000
Message-ID: <601658.patch.228b2aecb612@nixpkgs.nixlore.dev>
In-Reply-To: <601658@nixpkgs.nixlore.dev>
References: <601658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601658/commits/228b2aecb6120c56d09fe9d6f10a6e0f723354e9
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/li/libdvdcss/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libdvdcss/package.nix b/pkgs/by-name/li/libdvdcss/package.nix
index 99ca597cf859..a2598c562104 100644
--- a/pkgs/by-name/li/libdvdcss/package.nix
+++ b/pkgs/by-name/li/libdvdcss/package.nix
@@ -9,14 +9,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libdvdcss";
-  version = "1.5.0";
+  version = "1.6.0";
 
   src = fetchFromGitLab {
     domain = "code.videolan.org";
     owner = "videolan";
     repo = "libdvdcss";
     tag = finalAttrs.version;
-    hash = "sha256-xQWfAfxqsaLZN0HMozsqY5mSIO9KvZ5RAb4bj/f6WWo=";
+    hash = "sha256-DVIdVIchE6NqKBfYkOsQY62TO5bOwL8q2EFRBmHI1Js=";
   };
 
   nativeBuildInputs = [
