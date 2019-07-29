From: "Steven Shaw" <steven@steshaw.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] PULL_REQUEST_TEMPLATE: Add "Notify maintainers" section
Date: Mon, 29 Jul 2019 22:38:44 +0000
Message-ID: <65581.patch.955622f40e38@nixpkgs.nixlore.dev>
In-Reply-To: <65581@nixpkgs.nixlore.dev>
References: <65581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65581/commits/955622f40e388860242e1ea679e912df416b7c63
X-GitHub-Login: steshaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/PULL_REQUEST_TEMPLATE.md | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
index 5e8b84f3ce8e..a4f1c61e8f59 100644
--- a/.github/PULL_REQUEST_TEMPLATE.md
+++ b/.github/PULL_REQUEST_TEMPLATE.md
@@ -18,4 +18,6 @@
 - [ ] Ensured that relevant documentation is up to date
 - [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
 
----
+###### Notify maintainers
+
+cc @
