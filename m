From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/49] rosbag-resurrector: init at 0.9.0
Date: Mon, 21 Dec 2026 09:32:36 +0000
Message-ID: <605404.patch.a61f66a6f167@nixpkgs.nixlore.dev>
In-Reply-To: <605404@nixpkgs.nixlore.dev>
References: <605404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605404/commits/a61f66a6f16721bfe5d0b60fd5efe0fd9506f3c6
X-GitHub-Login: Uzlkav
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
