From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .editorconfig: fix invalid value for diffs/patches
Date: Wed, 20 May 2020 03:19:08 +0000
Message-ID: <88239.patch.ae876f032d9e@nixpkgs.nixlore.dev>
In-Reply-To: <88239@nixpkgs.nixlore.dev>
References: <88239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88239/commits/ae876f032d9ee906d8632d959e10af76d4a5bde2
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .editorconfig | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/.editorconfig b/.editorconfig
index 66cd7b8f4746..dab4bb0e80a0 100644
--- a/.editorconfig
+++ b/.editorconfig
@@ -13,9 +13,9 @@ charset = utf-8
 
 # Ignore diffs/patches
 [*.{diff,patch}]
-end_of_line = ignore
-insert_final_newline = ignore
-trim_trailing_whitespace = ignore
+end_of_line = unset
+insert_final_newline = unset
+trim_trailing_whitespace = unset
 
 # see https://nixos.org/nixpkgs/manual/#chap-conventions
 
