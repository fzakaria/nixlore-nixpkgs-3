From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appleseed: Fix non-executable items and Python bindings
Date: Sat, 21 Jul 2018 06:28:34 +0000
Message-ID: <43859.c406774469@nixpkgs.nixlore.dev>
In-Reply-To: <43859@nixpkgs.nixlore.dev>
References: <43859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43859#issuecomment-406774469
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43859&attempt_id=6752ccda-706f-46bd-b93f-29d9e9366708)

Attempted: appleseed, python.pkgs.appleseed

Partial log (click to expand)
```
shrinking /nix/store/wfzmv1rp9phv2xfy64jvc721m41013ll-appleseed-1.9.0-beta/lib/python2.7/appleseed/_appleseedpython.so
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wfzmv1rp9phv2xfy64jvc721m41013ll-appleseed-1.9.0-beta/lib  /nix/store/wfzmv1rp9phv2xfy64jvc721m41013ll-appleseed-1.9.0-beta/bin
patching script interpreter paths in /nix/store/wfzmv1rp9phv2xfy64jvc721m41013ll-appleseed-1.9.0-beta
/nix/store/wfzmv1rp9phv2xfy64jvc721m41013ll-appleseed-1.9.0-beta/bin/rendermanager.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/r99pik3abzrizbka8906ccs7vj837356-python-2.7.15/bin/python"
/nix/store/wfzmv1rp9phv2xfy64jvc721m41013ll-appleseed-1.9.0-beta/bin/convertmany.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/r99pik3abzrizbka8906ccs7vj837356-python-2.7.15/bin/python"
/nix/store/wfzmv1rp9phv2xfy64jvc721m41013ll-appleseed-1.9.0-beta/bin/cleanmany.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/r99pik3abzrizbka8906ccs7vj837356-python-2.7.15/bin/python"
/nix/store/wfzmv1rp9phv2xfy64jvc721m41013ll-appleseed-1.9.0-beta/bin/rendermany.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/r99pik3abzrizbka8906ccs7vj837356-python-2.7.15/bin/python"
/nix/store/wfzmv1rp9phv2xfy64jvc721m41013ll-appleseed-1.9.0-beta/bin/rendernode.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/r99pik3abzrizbka8906ccs7vj837356-python-2.7.15/bin/python"
checking for references to /build in /nix/store/wfzmv1rp9phv2xfy64jvc721m41013ll-appleseed-1.9.0-beta...
```
