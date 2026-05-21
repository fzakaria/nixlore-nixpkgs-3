From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] entroly: init at 1.0.93
Date: Thu, 21 May 2026 14:27:24 +0000
Message-ID: <522675.patch.ac56799965f5@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/ac56799965f5d04a0c97ed142ef88fe94b8b525a
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/entroly/package.nix | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 pkgs/by-name/en/entroly/package.nix

diff --git a/pkgs/by-name/en/entroly/package.nix b/pkgs/by-name/en/entroly/package.nix
new file mode 100644
index 000000000000..2a0aac433d98
--- /dev/null
+++ b/pkgs/by-name/en/entroly/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: with python3Packages; toPythonApplication entroly
