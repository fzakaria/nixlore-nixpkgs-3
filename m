From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Mon, 12 Nov 2018 22:11:20 +0000
Message-ID: <45950.c438046201@nixpkgs.nixlore.dev>
In-Reply-To: <45950@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#issuecomment-438046201
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```patch
--- /nix/store/x3bvg0rkqail8c8x467mdg3vg9d344vi-python3.6-gst-python-1.14.2/lib/python3.6/site-packages/gi/overrides/Gst.py
+++ /nix/store/yn8wyvy3j5hry11rjiwr3062k0dv1rjf-python3.6-gst-python-1.14.2/lib/python3.6/site-packages/gi/overrides/Gst.py
@@ -566,7 +566,7 @@
                                   time % Gst.SECOND)
 __all__.append('TIME_ARGS')
 
-import _gi_gst
+from . import _gi_gst
 _gi_gst
 
 # maybe more python and less C some day if core turns a bit more introspection
```
