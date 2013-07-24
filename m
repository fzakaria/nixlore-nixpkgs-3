From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Calibre is broken
Date: Wed, 24 Jul 2013 22:21:27 +0000
Message-ID: <777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/777
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After installing Calibre:
```
$ calibre --version
Traceback (most recent call last):
  File "/nix/store/vz682gbmgmqjabk9c4idwkv70wn9fl4h-calibre-0.8.70/bin/.calibre-wrapped", line 19, in <module>
    from calibre.gui2.main import main
  File "/nix/store/vz682gbmgmqjabk9c4idwkv70wn9fl4h-calibre-0.8.70/lib/calibre/calibre/gui2/main.py", line 16, in <module>
    from calibre.gui2.main_window import option_parser as _option_parser
  File "/nix/store/vz682gbmgmqjabk9c4idwkv70wn9fl4h-calibre-0.8.70/lib/calibre/calibre/gui2/main_window.py", line 12, in <module>
    from calibre.gui2.dialogs.conversion_error import ConversionErrorDialog
  File "/nix/store/vz682gbmgmqjabk9c4idwkv70wn9fl4h-calibre-0.8.70/lib/calibre/calibre/gui2/dialogs/conversion_error.py", line 5, in <module>
    from calibre.gui2.dialogs.conversion_error_ui import Ui_ConversionErrorDialog
  File "/nix/store/vz682gbmgmqjabk9c4idwkv70wn9fl4h-calibre-0.8.70/lib/calibre/calibre/gui2/dialogs/conversion_error_ui.py", line 21
    return _("ERROR"))
                     ^
SyntaxError: invalid syntax
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/777
