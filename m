From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] rosbag-resurrector: init at 0.9.0
Date: Thu, 14 May 2026 20:29:29 +0000
Message-ID: <520196.patch.1bc6c20a8bff@nixpkgs.nixlore.dev>
In-Reply-To: <520196@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196/commits/1bc6c20a8bff05f5cfa276f400cf68a56d2cfa72
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rosbag-resurrector/package.nix | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 pkgs/by-name/ro/rosbag-resurrector/package.nix

diff --git a/pkgs/by-name/ro/rosbag-resurrector/package.nix b/pkgs/by-name/ro/rosbag-resurrector/package.nix
new file mode 100644
index 000000000000..cf746d4bcfd5
--- /dev/null
+++ b/pkgs/by-name/ro/rosbag-resurrector/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: with python3Packages; toPythonApplication rosbag-resurrector
