From: "Daniel Schaefer" <git@danielschaefer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pkgs/servers/x11/xorg: Git-ignore download-cache
Date: Fri, 02 Aug 2019 16:52:00 +0000
Message-ID: <65806.patch.c2466ced9531@nixpkgs.nixlore.dev>
In-Reply-To: <65806@nixpkgs.nixlore.dev>
References: <65806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65806/commits/c2466ced95318d8cbeaf6efe972f7c296a98c4e6
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's generated when updating using generate-expr-from-tarballs.pl
---
 pkgs/servers/x11/xorg/.gitignore | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 pkgs/servers/x11/xorg/.gitignore

diff --git a/pkgs/servers/x11/xorg/.gitignore b/pkgs/servers/x11/xorg/.gitignore
new file mode 100644
index 000000000000..1bf88f244e80
--- /dev/null
+++ b/pkgs/servers/x11/xorg/.gitignore
@@ -0,0 +1 @@
+download-cache/
