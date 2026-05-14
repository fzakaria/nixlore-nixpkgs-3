From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rosbag-resurrector: init at 0.9.0
Date: Thu, 14 May 2026 20:29:28 +0000
Message-ID: <520196.patch.6cf460ca7540@nixpkgs.nixlore.dev>
In-Reply-To: <520196@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196/commits/6cf460ca754070e69da0e155b379860eaca94fac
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
index 000000000000..629ebd6a5df5
--- /dev/null
+++ b/pkgs/by-name/ro/rosbag-resurrector/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.rosbag-resurrector
