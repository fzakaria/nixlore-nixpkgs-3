From: "sindikat" <sindikat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mnemosyne: no module named webob
Date: Tue, 15 Dec 2015 17:31:57 +0000
Message-ID: <11746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11746
X-GitHub-Login: sindikat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use latest NixOS, I run Mnemosyne, and it throws the following trace:
```
libpng warning: iCCP: known incorrect sRGB profile
libpng warning: iCCP: known incorrect sRGB profile
libpng warning: iCCP: known incorrect sRGB profile
libpng warning: iCCP: known incorrect sRGB profile
libpng warning: iCCP: known incorrect sRGB profile
An unexpected error has occurred.
Please forward the following info to the developers:

Traceback (innermost last):
  File "/nix/store/fs5zk1m7cb2xjyzbmvcwxbs2fgyr8wi0-python2.7-mnemosyne-2.3.2/bin/.mnemosyne-wrapped", line 192, in <module>
    debug_file=options.debug_file)
  File "/nix/store/fs5zk1m7cb2xjyzbmvcwxbs2fgyr8wi0-python2.7-mnemosyne-2.3.2/lib/python2.7/site-packages/mnemosyne/libmnemosyne/__init__.py", line 174, in initialise
    self.register_components()
  File "/nix/store/fs5zk1m7cb2xjyzbmvcwxbs2fgyr8wi0-python2.7-mnemosyne-2.3.2/lib/python2.7/site-packages/mnemosyne/libmnemosyne/__init__.py", line 244, in register_components
    exec("from %s import %s" % (module_name, class_name))
  File "<string>", line 1, in <module>
  File "/nix/store/fs5zk1m7cb2xjyzbmvcwxbs2fgyr8wi0-python2.7-mnemosyne-2.3.2/lib/python2.7/site-packages/mnemosyne/pyqt_ui/qt_web_server.py", line 13, in <module>
    from mnemosyne.web_server.web_server import WebServer
  File "/nix/store/fs5zk1m7cb2xjyzbmvcwxbs2fgyr8wi0-python2.7-mnemosyne-2.3.2/lib/python2.7/site-packages/mnemosyne/web_server/web_server.py", line 13, in <module>
    from webob import Request
 ImportError: No module named webob
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11746
