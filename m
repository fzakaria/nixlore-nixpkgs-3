From: "Antonio Spadaro" <9268789+ilovelinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/33] dhcpig: remove tochiaha from maintainers
Date: Tue, 22 Dec 2026 19:13:30 +0000
Message-ID: <606072.patch.b2fa0251b8e7@nixpkgs.nixlore.dev>
In-Reply-To: <606072@nixpkgs.nixlore.dev>
References: <606072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606072/commits/b2fa0251b8e7cdf5b8d4f9e85cc3c6add069fd79
X-GitHub-Login: ilovelinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dh/dhcpig/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dh/dhcpig/package.nix b/pkgs/by-name/dh/dhcpig/package.nix
index af596e29db95..1a5ef634ea0d 100644
--- a/pkgs/by-name/dh/dhcpig/package.nix
+++ b/pkgs/by-name/dh/dhcpig/package.nix
@@ -32,7 +32,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     description = "Tool to perform advanced DHCP exhaustion attack";
     homepage = "https://github.com/kamorin/DHCPig";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = [ ];
     mainProgram = "dhcpig";
   };
 })
