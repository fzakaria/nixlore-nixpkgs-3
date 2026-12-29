From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/35] scss-lint: add meta.mainProgram
Date: Tue, 29 Dec 2026 04:56:08 +0000
Message-ID: <608806.patch.25e70bcffcba@nixpkgs.nixlore.dev>
In-Reply-To: <608806@nixpkgs.nixlore.dev>
References: <608806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608806/commits/25e70bcffcbac750d9ceb6f91dd8cc6aa93057c8
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (DeepSeek V4.1 Flash)
---
 pkgs/by-name/sc/scss-lint/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sc/scss-lint/package.nix b/pkgs/by-name/sc/scss-lint/package.nix
index 99050ed45ac4..1cc3369b2111 100644
--- a/pkgs/by-name/sc/scss-lint/package.nix
+++ b/pkgs/by-name/sc/scss-lint/package.nix
@@ -12,6 +12,7 @@ bundlerApp {
   passthru.updateScript = bundlerUpdateScript "scss-lint";
 
   meta = {
+    mainProgram = "scss-lint";
     description = "Tool to help keep your SCSS files clean and readable";
     homepage = "https://github.com/brigade/scss-lint";
     license = lib.licenses.mit;
