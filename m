From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] waterfox: init
Date: Tue, 30 Dec 2025 13:52:17 +0000
Message-ID: <475318.patch.4d43738eadce@nixpkgs.nixlore.dev>
In-Reply-To: <475318@nixpkgs.nixlore.dev>
References: <475318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475318/commits/4d43738eadceb38ea7eb2bb8d929f8230ff4b21d
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Defelo <mail@defelo.de>
---
 pkgs/by-name/wa/waterfox/package.nix | 3 +++
 1 file changed, 3 insertions(+)
 create mode 100644 pkgs/by-name/wa/waterfox/package.nix

diff --git a/pkgs/by-name/wa/waterfox/package.nix b/pkgs/by-name/wa/waterfox/package.nix
new file mode 100644
index 000000000000..778a9ec04be6
--- /dev/null
+++ b/pkgs/by-name/wa/waterfox/package.nix
@@ -0,0 +1,3 @@
+{ waterfox-unwrapped, wrapFirefox, ... }:
+
+wrapFirefox waterfox-unwrapped { }
