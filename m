From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: use tested version when `doCheckByDefault` is set
Date: Wed, 18 Jul 2018 12:29:58 +0000
Message-ID: <43702.c405913873@nixpkgs.nixlore.dev>
In-Reply-To: <43702@nixpkgs.nixlore.dev>
References: <43702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43702#issuecomment-405913873
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43702&attempt_id=09f60c2b-648a-4d3a-8c3f-f290b58191a2)

Attempted: glib

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/fdkivigqj2bs5bq1h4wm8ig8vlxijmyz-glib-2.56.0-dev/lib  /nix/store/fdkivigqj2bs5bq1h4wm8ig8vlxijmyz-glib-2.56.0-dev/bin
patching script interpreter paths in /nix/store/fdkivigqj2bs5bq1h4wm8ig8vlxijmyz-glib-2.56.0-dev
/nix/store/fdkivigqj2bs5bq1h4wm8ig8vlxijmyz-glib-2.56.0-dev/bin/glib-gettextize: interpreter directive changed from " /bin/sh" to "/nix/store/xlv8nwq2cbxm2yancb3yk3424ziyb91q-bash-4.4-p23/bin/sh"
/nix/store/fdkivigqj2bs5bq1h4wm8ig8vlxijmyz-glib-2.56.0-dev/bin/gdbus-codegen: interpreter directive changed from "/usr/bin/env /nix/store/85f7frkl9amv34wsblmasklhh0s38xra-python-2.7.15/bin/python" to "/nix/store/85f7frkl9amv34wsblmasklhh0s38xra-python-2.7.15/bin/python"
checking for references to /build in /nix/store/fdkivigqj2bs5bq1h4wm8ig8vlxijmyz-glib-2.56.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/vahlnrz9akdvafidyjd8mg1cab9a2sp5-glib-2.56.0-devdoc
strip is /nix/store/h0nc84ybvb8g724fwysvcghh1675wjli-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/vahlnrz9akdvafidyjd8mg1cab9a2sp5-glib-2.56.0-devdoc
checking for references to /build in /nix/store/vahlnrz9akdvafidyjd8mg1cab9a2sp5-glib-2.56.0-devdoc...
/nix/store/cyzc22q7yfrd6m2rlmfiv37ag98sbnxi-glib-2.56.0
```
