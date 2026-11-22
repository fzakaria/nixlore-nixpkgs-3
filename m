From: "PeHeReBe" <54329944+PeHeReBe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/24] maintainers: add PeHeReBe to vscode maintainers
Date: Sun, 22 Nov 2026 08:01:36 +0000
Message-ID: <591631.patch.accc2a60bbde@nixpkgs.nixlore.dev>
In-Reply-To: <591631@nixpkgs.nixlore.dev>
References: <591631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591631/commits/accc2a60bbde6ad00af636fc9ff245f9fb02fdc5
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix             | 6 ++++++
 pkgs/applications/editors/vscode/vscode.nix | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e12c0eea6b3c..66c3f3e7a79c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -23500,6 +23500,12 @@
     githubId = 920910;
     name = "peelz";
   };
+  PeHeReBe = {
+    email = "peherebe@gmail.com";
+    github = "PeHeReBe";
+    githubId = 54329944;
+    name = "PeHeReBe";
+  };
   peigongdsd = {
     email = "peigong2013@outlook.com";
     github = "peigongdsd";
diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
index c8621b8fa038..8213d855508e 100644
--- a/pkgs/applications/editors/vscode/vscode.nix
+++ b/pkgs/applications/editors/vscode/vscode.nix
@@ -128,6 +128,7 @@ buildVscode {
       johnrtitor
       jefflabonte
       Max-42
+      PeHeReBe
       wetrustinprize
       oenu
       yuannan
