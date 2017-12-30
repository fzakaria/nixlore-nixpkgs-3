From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Flipped URI slashes
Date: Sat, 30 Dec 2017 22:37:59 +0000
Message-ID: <33217.patch.6caf7c9d85ca@nixpkgs.nixlore.dev>
In-Reply-To: <33217@nixpkgs.nixlore.dev>
References: <33217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33217/commits/6caf7c9d85ca23dd87dd25730137e3cae02949e8
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/haskell.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
index 59951d46a79a..74cb0da15700 100644
--- a/doc/languages-frameworks/haskell.section.md
+++ b/doc/languages-frameworks/haskell.section.md
@@ -339,7 +339,7 @@ hoogle server --local -p 8080
 and navigate to http://localhost:8080/ for your own local
 [Hoogle](https://www.haskell.org/hoogle/). The `--local` flag makes the hoogle
 server serve files from your nix store over http, without the flag it will use
-`file:\\` URIs. Note, however, that Firefox and possibly other browsers
+`file://` URIs. Note, however, that Firefox and possibly other browsers
 disallow navigation from `http://` to `file://` URIs for security reasons,
 which might be quite an inconvenience. Versions before v5 did not have this
 flag. See
