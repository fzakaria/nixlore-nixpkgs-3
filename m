From: "confus" <con-f-use@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] devpi-client: add confus as maintainer
Date: Mon, 14 Dec 2026 16:25:57 +0000
Message-ID: <602380.patch.dce48c94f642@nixpkgs.nixlore.dev>
In-Reply-To: <602380@nixpkgs.nixlore.dev>
References: <602380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602380/commits/dce48c94f6426b84f87b5ddbaaad94c08756f454
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 21c44adc3f0af3b907bbb323ce816f3729d64f5f)
---
 pkgs/by-name/de/devpi-client/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/de/devpi-client/package.nix b/pkgs/by-name/de/devpi-client/package.nix
index 2b4b2e052dbd..53a5aa3efc43 100644
--- a/pkgs/by-name/de/devpi-client/package.nix
+++ b/pkgs/by-name/de/devpi-client/package.nix
@@ -77,6 +77,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     changelog = "https://github.com/devpi/devpi/blob/client-${finalAttrs.version}/client/CHANGELOG";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
+      confus
       lewo
       makefu
     ];
