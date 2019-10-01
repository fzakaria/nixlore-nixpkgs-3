From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urh: 2.7.3 -> 2.8.0
Date: Tue, 01 Oct 2019 19:46:08 +0000
Message-ID: <69979.c537198362@nixpkgs.nixlore.dev>
In-Reply-To: <69979@nixpkgs.nixlore.dev>
References: <69979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69979#issuecomment-537198362
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not run for me:
```
Traceback (most recent call last):
  File "/nix/store/0alj5z3q7hd7y4y860pap2pvd8gg7z62-urh-2.7.5/bin/.urh-wrapped", line 11, in <module>
    sys.exit(main())
  File "/nix/store/0alj5z3q7hd7y4y860pap2pvd8gg7z62-urh-2.7.5/lib/python3.7/site-packages/urh/main.py", line 100, in main
    from urh.controller.MainController import MainController
  File "/nix/store/0alj5z3q7hd7y4y860pap2pvd8gg7z62-urh-2.7.5/lib/python3.7/site-packages/urh/controller/MainController.py", line 15, in <module>
    from urh.controller.dialogs.OptionsDialog import OptionsDialog
  File "/nix/store/0alj5z3q7hd7y4y860pap2pvd8gg7z62-urh-2.7.5/lib/python3.7/site-packages/urh/controller/dialogs/OptionsDialog.py", line 15, in <module>
    from urh.dev.native import ExtensionHelper
  File "/nix/store/0alj5z3q7hd7y4y860pap2pvd8gg7z62-urh-2.7.5/lib/python3.7/site-packages/urh/dev/native/ExtensionHelper.py", line 10, in <module>
    from setuptools import Extension
ModuleNotFoundError: No module named 'setuptools'

```
