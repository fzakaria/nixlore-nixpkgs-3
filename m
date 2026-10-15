From: "Leonard Sheng Sheng Lee" <leonard.sheng.sheng.lee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maka-desktop: init at 0.2.2
Date: Thu, 15 Oct 2026 21:01:45 +0000
Message-ID: <574603.patch.59d53e368819@nixpkgs.nixlore.dev>
In-Reply-To: <574603@nixpkgs.nixlore.dev>
References: <574603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574603/commits/59d53e368819c6ca63eb1ad5907222b615dab60a
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Expose the desktop build as a separate package.

Assisted-by: OpenAI Codex (gpt-6)
Signed-off-by: Leonard Sheng Sheng Lee <leonard.sheng.sheng.lee@gmail.com>
---
 pkgs/by-name/ma/maka-desktop/package.nix | 3 +++
 1 file changed, 3 insertions(+)
 create mode 100644 pkgs/by-name/ma/maka-desktop/package.nix

diff --git a/pkgs/by-name/ma/maka-desktop/package.nix b/pkgs/by-name/ma/maka-desktop/package.nix
new file mode 100644
index 000000000000..0cd2678884f3
--- /dev/null
+++ b/pkgs/by-name/ma/maka-desktop/package.nix
@@ -0,0 +1,3 @@
+{ maka }:
+
+maka.override { withDesktop = true; }
