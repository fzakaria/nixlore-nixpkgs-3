From: "Yegor Timoshenko" <yegortimoshenko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] CODEOWNERS: exclude lib/licenses.nix
Date: Thu, 16 Nov 2017 20:28:23 +0000
Message-ID: <31758.patch.f74945755ab2@nixpkgs.nixlore.dev>
In-Reply-To: <31758@nixpkgs.nixlore.dev>
References: <31758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31758/commits/f74945755ab220667fbe6458c45fdac2fb55ca7c
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/CODEOWNERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index 9e89cc78954f..e5708fba168f 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -83,3 +83,4 @@
 
 # https://github.com/NixOS/nixpkgs/issues/31401
 /lib/maintainers.nix @ghost
+/lib/licenses.nix @ghost
