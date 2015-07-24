From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?texmacs:_Doesn=E2=80=99t_find_TeX_font_files_on_startup?=
Date: Fri, 24 Jul 2015 10:14:21 +0000
Message-ID: <8973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8973
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It tries to find `TeX` and obviously fails.
Afterwards, the menu fonts are very fuzzy.

Full startup message:

```
# texmacs 
Welcome to TeXmacs 1.0.7.11
------------------------------------------------------------------------------
Since this seems to be the first time you have run this
version of TeXmacs, I will first analyze your system
in order to set up some TeX paths in the correct way.
This may take some seconds; the result can be found in

    /home/philip/.TeXmacs/system/settings.scm

------------------------------------------------------------------------------
TeXmacs] kpsepath does not work with your TeX distribution
TeXmacs] kpsewhich works with your TeX distribution
TeXmacs] mktextfm works with your TeX distribution
TeXmacs] mktexpk works with your TeX distribution
TeXmacs] texhash works with your TeX distribution
TeXmacs] locate does not work; I will try something else
------------------------------------------------------------------------------
I could not find a TeX system on your system
If you did install one, please set the system variables

    TEX_TFM_PATH
    TEX_PK_PATH

with the paths where the tfm resp. pk file
can be found on your system and restart TeXmacs
------------------------------------------------------------------------------
WARNING: fonts may not be displayed correctly
Either install a TeX system or make sure that
you installed the TeXmacs-extra-fonts package
------------------------------------------------------------------------------
TeXmacs] Trying to create ecrm10.123pk from 300 dpi
TeXmacs] Metafont works with 300 dpi ec-fonts
------------------------------------------------------------------------------
Installation completed successfully !
I will now start up the editor
------------------------------------------------------------------------------
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8973
