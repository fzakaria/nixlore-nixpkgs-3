From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] persepolis: 3.1.0 -> 3.2.0
Date: Tue, 01 Oct 2019 00:33:46 +0000
Message-ID: <69752.r295319041@nixpkgs.nixlore.dev>
In-Reply-To: <69752@nixpkgs.nixlore.dev>
References: <69752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69752#pullrequestreview-295319041
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

double wrapped, plus missing `setuptools` as a dependency
```
[3 built, 15 copied (76.9 MiB), 17.3 MiB DL]
https://github.com/NixOS/nixpkgs/pull/69752
1 package were build:
persepolis
```
```
$ ./results/persepolis/bin/persepolis --help
Traceback (most recent call last):
  File "/nix/store/4a6plyxiqy5spgph1liwpsswxmb99016-persepolis-3.2.0/bin/..persepolis-wrapped-wrapped", line 7, in <module>
    from persepolis.scripts.persepolis import main
  File "/nix/store/4a6plyxiqy5spgph1liwpsswxmb99016-persepolis-3.2.0/lib/python3.7/site-packages/persepolis/scripts/persepolis.py", line 93, in <module>
    from persepolis.scripts.mainwindow import MainWindow
  File "/nix/store/4a6plyxiqy5spgph1liwpsswxmb99016-persepolis-3.2.0/lib/python3.7/site-packages/persepolis/scripts/mainwindow.py", line 26, in <module>
    from persepolis.scripts.setting import PreferencesWindow
  File "/nix/store/4a6plyxiqy5spgph1liwpsswxmb99016-persepolis-3.2.0/lib/python3.7/site-packages/persepolis/scripts/setting.py", line 18, in <module>
    from persepolis.gui.setting_ui import Setting_Ui, KeyCapturingWindow_Ui
  File "/nix/store/4a6plyxiqy5spgph1liwpsswxmb99016-persepolis-3.2.0/lib/python3.7/site-packages/persepolis/gui/setting_ui.py", line 22, in <module>
    import pkg_resources
ModuleNotFoundError: No module named 'pkg_resources'```
