From: "snicket2100" <57048005+snicket2100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] installation-cd-graphical-base.nix: adding git
Date: Sun, 02 Feb 2020 17:29:46 +0000
Message-ID: <79097.patch.7148771bb9b0@nixpkgs.nixlore.dev>
In-Reply-To: <79097@nixpkgs.nixlore.dev>
References: <79097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79097/commits/7148771bb9b0b273a26021463878fc93eb3d9745
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../installer/cd-dvd/installation-cd-graphical-base.nix        | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
index e0b558dcb0d8..82e6a8fd06ad 100644
--- a/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
+++ b/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
@@ -44,6 +44,9 @@ with lib;
     pkgs.bvi # binary editor
     pkgs.joe
 
+    # Include some version control tools.
+    pkgs.gitFull
+
     # Firefox for reading the manual.
     pkgs.firefox
 
