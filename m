From: "Damien Cassou" <damien.cassou@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add more manual-related files to .gitignore
Date: Mon, 21 Jul 2014 13:52:41 +0000
Message-ID: <3333.patch.4cfeedd6c125@nixpkgs.nixlore.dev>
In-Reply-To: <3333@nixpkgs.nixlore.dev>
References: <3333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3333/commits/4cfeedd6c1259d0b9fb341c98f9324dd7ef05c2e
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .gitignore | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/.gitignore b/.gitignore
index d43399383a09..533ae79fa5e8 100644
--- a/.gitignore
+++ b/.gitignore
@@ -9,3 +9,7 @@ result-*
 /doc/manual.html
 /doc/manual.pdf
 .version-suffix
+/nixos/doc/manual/manual.html
+/nixos/doc/manual/manual.pdf
+/nixos/doc/manual/options-db.xml
+/nixos/doc/manual/version
