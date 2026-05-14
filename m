From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rosbag-resurrector: init at 0.9.0
Date: Thu, 14 May 2026 20:29:28 +0000
Message-ID: <520196.patch.5549bd60aa17@nixpkgs.nixlore.dev>
In-Reply-To: <520196@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196/commits/5549bd60aa1792b7992cc7aac1118f2ca857d3f2
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rosbag-resurrector/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/rosbag-resurrector/package.nix b/pkgs/by-name/ro/rosbag-resurrector/package.nix
index cf746d4bcfd5..629ebd6a5df5 100644
--- a/pkgs/by-name/ro/rosbag-resurrector/package.nix
+++ b/pkgs/by-name/ro/rosbag-resurrector/package.nix
@@ -1 +1 @@
-{ python3Packages }: with python3Packages; toPythonApplication rosbag-resurrector
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.rosbag-resurrector
