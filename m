From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rosbag-resurrector: init at 0.9.0
Date: Thu, 14 May 2026 20:29:28 +0000
Message-ID: <520196.patch.6bfd1ca59a2e@nixpkgs.nixlore.dev>
In-Reply-To: <520196@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196/commits/6bfd1ca59a2e8b0b2feefed3233606f5acc49649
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
