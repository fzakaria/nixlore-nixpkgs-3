From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gimp import pygtk error
Date: Fri, 21 Dec 2012 22:58:44 +0000
Message-ID: <223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
(gimp:25808): LibGimpBase-WARNING **: gimp: gimp_wire_read(): error
Traceback (most recent call last):
  File "/nix/store/k52r98d6xqqf5aky4gah80ca2xak1s5x-gimp-2.8.2/lib/gimp/2.0/plug-ins/text-brush.py", line 20, in <module>
    from gimpfu import *
  File "/nix/store/k52r98d6xqqf5aky4gah80ca2xak1s5x-gimp-2.8.2/lib/gimp/2.0/python/gimpfu.py", line 76, in <module>
    import gimp
ImportError: could not import pygtk

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/223
