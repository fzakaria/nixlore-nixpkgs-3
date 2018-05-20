From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] nixos docs: ignore generated files
Date: Sun, 20 May 2018 22:56:54 +0000
Message-ID: <40844.patch.760be1907a38@nixpkgs.nixlore.dev>
In-Reply-To: <40844@nixpkgs.nixlore.dev>
References: <40844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40844/commits/760be1907a38d3af4272797e9846f65e597efc2a
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fd2dce9708ff68e8a5474d9bf691a23c52c7273e)
(cherry picked from commit 0d9597868bc5330c706f02870479a48aa79f7385)
---
 nixos/doc/manual/.gitignore | 2 ++
 1 file changed, 2 insertions(+)
 create mode 100644 nixos/doc/manual/.gitignore

diff --git a/nixos/doc/manual/.gitignore b/nixos/doc/manual/.gitignore
new file mode 100644
index 000000000000..879282624217
--- /dev/null
+++ b/nixos/doc/manual/.gitignore
@@ -0,0 +1,2 @@
+generated
+manual-combined.xml
