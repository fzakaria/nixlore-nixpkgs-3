From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: 2.54.3 -> 2.56.0
Date: Wed, 14 Mar 2018 17:17:02 +0000
Message-ID: <36994.c373103533@nixpkgs.nixlore.dev>
In-Reply-To: <36994@nixpkgs.nixlore.dev>
References: <36994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36994#issuecomment-373103533
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36994&attempt_id=504c17e1-cb31-4f6f-9777-3723d9fd86df)

Attempted: glib

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/slggzv99kinwm4c2lm7wfmifh8y69l7r-glib-2.56.0-dev/lib  /nix/store/slggzv99kinwm4c2lm7wfmifh8y69l7r-glib-2.56.0-dev/bin
patching script interpreter paths in /nix/store/slggzv99kinwm4c2lm7wfmifh8y69l7r-glib-2.56.0-dev
/nix/store/slggzv99kinwm4c2lm7wfmifh8y69l7r-glib-2.56.0-dev/bin/glib-gettextize: interpreter directive changed from " /bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/slggzv99kinwm4c2lm7wfmifh8y69l7r-glib-2.56.0-dev/bin/gdbus-codegen: interpreter directive changed from "/usr/bin/env /nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/bin/python" to "/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/bin/python"
checking for references to /build in /nix/store/slggzv99kinwm4c2lm7wfmifh8y69l7r-glib-2.56.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/fss61rgarsbxadnr198hj3x0dzza1ail-glib-2.56.0-devdoc
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/fss61rgarsbxadnr198hj3x0dzza1ail-glib-2.56.0-devdoc
/nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0
checking for references to /build in /nix/store/fss61rgarsbxadnr198hj3x0dzza1ail-glib-2.56.0-devdoc...
```
