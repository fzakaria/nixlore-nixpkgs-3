From: "Armijn Hemel" <armijn@tjaldur.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] explicitely require python2
Date: Thu, 25 May 2017 22:08:42 +0000
Message-ID: <26105.patch.3159aa064db6@nixpkgs.nixlore.dev>
In-Reply-To: <26105@nixpkgs.nixlore.dev>
References: <26105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26105/commits/3159aa064db673e5e07bcf0cbbe4defdb4c3e069
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/nix-guix-correlate.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/scripts/nix-guix-correlate.py b/maintainers/scripts/nix-guix-correlate.py
index 450c12f64006..d936c16a2f00 100644
--- a/maintainers/scripts/nix-guix-correlate.py
+++ b/maintainers/scripts/nix-guix-correlate.py
@@ -1,4 +1,4 @@
-#!/usr/bin/env python
+#!/usr/bin/env python2
 
 '''
 A simple script to correlate the JSON package data from Nix and Guix and
