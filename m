From: "Calvin Kim" <ccychc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] chromium-xorg-conf: init (not versioned)
Date: Thu, 22 Aug 2019 09:21:07 +0000
Message-ID: <67241.patch.feed10306a1e@nixpkgs.nixlore.dev>
In-Reply-To: <67241@nixpkgs.nixlore.dev>
References: <67241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67241/commits/feed10306a1e45d701999944b78b92c8c555d59c
X-GitHub-Login: kcalvinalvin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/chromium-xorg-conf/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)
 create mode 100644 pkgs/os-specific/linux/chromium-xorg-conf/default.nix

diff --git a/pkgs/os-specific/linux/chromium-xorg-conf/default.nix b/pkgs/os-specific/linux/chromium-xorg-conf/default.nix
new file mode 100644
index 000000000000..58038923890b
--- /dev/null
+++ b/pkgs/os-specific/linux/chromium-xorg-conf/default.nix
@@ -0,0 +1,8 @@
+{fetchgit }:
+
+fetchgit {
+  name = "chromium-xorg-conf";
+  url = "https://chromium.googlesource.com/chromiumos/platform/xorg-conf";
+  rev = "26fb9d57e195c7e467616b35b17e2b5d279c1514";
+  sha256 = "0643y3l3hjk4mv4lm3h9z56h990q6k11hcr10lcqppgsii0d3zcf";
+}
