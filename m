From: "faetalize" <oss@faetalize.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] waytator-minimal: init at 1.8.0
Date: Mon, 30 Nov 2026 20:24:07 +0000
Message-ID: <595779.patch.061bf2922c16@nixpkgs.nixlore.dev>
In-Reply-To: <595779@nixpkgs.nixlore.dev>
References: <595779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595779/commits/061bf2922c16739d31e96fbb9c1ec6c2c20d85f7
X-GitHub-Login: faetalize
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waytator-minimal/package.nix | 3 +++
 1 file changed, 3 insertions(+)
 create mode 100644 pkgs/by-name/wa/waytator-minimal/package.nix

diff --git a/pkgs/by-name/wa/waytator-minimal/package.nix b/pkgs/by-name/wa/waytator-minimal/package.nix
new file mode 100644
index 000000000000..2b6bbed5eb75
--- /dev/null
+++ b/pkgs/by-name/wa/waytator-minimal/package.nix
@@ -0,0 +1,3 @@
+{ waytator }:
+
+waytator.override { enableOcr = false; }
