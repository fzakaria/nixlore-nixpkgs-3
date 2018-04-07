From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: Fixes in-text callouts and screen callouts.
Date: Sat, 07 Apr 2018 20:24:29 +0000
Message-ID: <38569.patch.d807aa1c8d62@nixpkgs.nixlore.dev>
In-Reply-To: <38569@nixpkgs.nixlore.dev>
References: <38569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38569/commits/d807aa1c8d621912af2dfd05be4ab388a4db926a
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/overrides.css | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/doc/overrides.css b/doc/overrides.css
index dd11eab82a8a..4c7d4a31be2d 100644
--- a/doc/overrides.css
+++ b/doc/overrides.css
@@ -1,4 +1,5 @@
-
+.docbook .xref img[src^=images\/callouts\/],
+.screen img,
 .programlisting img {
     width: 1em;
 }
