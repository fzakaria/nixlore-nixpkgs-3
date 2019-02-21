From: "Yegor Timoshenko" <yegortimoshenko@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/29] nixpkgs: add symlink to self
Date: Thu, 21 Feb 2019 16:06:57 +0000
Message-ID: <56157.patch.9cbdca49a3d0@nixpkgs.nixlore.dev>
In-Reply-To: <56157@nixpkgs.nixlore.dev>
References: <56157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56157/commits/9cbdca49a3d0be84996942343b34f6f7fa076e1b
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can be removed once we use our iPXE images for Packet deployment.
---
 nixpkgs | 1 +
 1 file changed, 1 insertion(+)
 create mode 120000 nixpkgs

diff --git a/nixpkgs b/nixpkgs
new file mode 120000
index 000000000000..945c9b46d684
--- /dev/null
+++ b/nixpkgs
@@ -0,0 +1 @@
+.
\ No newline at end of file
