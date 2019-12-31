From: "saggzz" <paul.bajorat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/21] Update and rename mayday.md to home-manager.md
Date: Tue, 31 Dec 2019 13:06:22 +0000
Message-ID: <76734.patch.d4f284443494@nixpkgs.nixlore.dev>
In-Reply-To: <76734@nixpkgs.nixlore.dev>
References: <76734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76734/commits/d4f284443494f738c7f48515784e9209f88e3ca4
X-GitHub-Login: joriatyBen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 home-manager.md | 25 +++++++++++++++++++++++++
 mayday.md       | 21 ---------------------
 2 files changed, 25 insertions(+), 21 deletions(-)
 create mode 100644 home-manager.md
 delete mode 100644 mayday.md

diff --git a/home-manager.md b/home-manager.md
new file mode 100644
index 000000000000..411c379c323e
--- /dev/null
+++ b/home-manager.md
@@ -0,0 +1,25 @@
+Installed rycees home-manager in my user environment. 
+After installing `$ man home-configuration.nix` shows config options, while `$ home-manager news` shows some
+relevant or changed, available items. To edit the `home.nix` file kinda `configuration.nix` go to `/home/user/.config/nixpkgs/home.nix`
+
+1. Home Manager and (home.nix) files....
+2. Flameshot
+3. taschenrechner: node(.js) oder nix repl oder python
+für Hex etc. bc
+4. windowmanager i3
+5. for Home Manager autorandr repesents a fingerprint which reprsents your optional screen connections (VGA, HDMI, ...)
+6. bwm_ng systemmonitor
+7. graphviz decision tree
+8. gnupg
+9. jdk
+10. jetbrains.idea-ultimate
+11. jq json viewer
+12. libreoffice
+13. linphone
+14. maven
+15. ncdu where are your files stored and how big is their amount
+16. nmap
+17. tig shows git history
+18. xfce.thunar
+19. think about vagrant lxc
+20. push home manager to git (git init ...)
diff --git a/mayday.md b/mayday.md
deleted file mode 100644
index ab0e72e98dd8..000000000000
--- a/mayday.md
+++ /dev/null
@@ -1,21 +0,0 @@
-1. Home Manager and (home.nix) files....
-2. Flameshot
-3. taschenrechner: node(.js) oder nix repl oder python
-für Hex etc. bc
-4. windowmanager i3
-5. for Home Manager autorandr repesents a fingerprint which reprsents your optional screen connections (VGA, HDMI, ...)
-6. bwm_ng systemmonitor
-7. graphviz decision tree
-8. gnupg
-9. jdk
-10. jetbrains.idea-ultimate
-11. jq json viewer
-12. libreoffice
-13. linphone
-14. maven
-15. ncdu where are your files stored and how big is their amount
-16. nmap
-17. tig shows git history
-18. xfce.thunar
-19. think about vagrant lxc
-20. push home manager to git (git init ...)
