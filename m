From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] "libiconv" fixes re:musl
Date: Mon, 26 Mar 2018 06:59:35 +0000
Message-ID: <37835.c376065289@nixpkgs.nixlore.dev>
In-Reply-To: <37835@nixpkgs.nixlore.dev>
References: <37835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37835#issuecomment-376065289
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37835&attempt_id=6e049cea-3496-407c-ac69-605f10806190)

Attempted: glib, man-db

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/pgvg4azmr4983lckrrqlzc5fx1p8jm4r-glib-2.56.0-dev
/nix/store/pgvg4azmr4983lckrrqlzc5fx1p8jm4r-glib-2.56.0-dev/bin/glib-gettextize: interpreter directive changed from " /bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/pgvg4azmr4983lckrrqlzc5fx1p8jm4r-glib-2.56.0-dev/bin/gdbus-codegen: interpreter directive changed from "/usr/bin/env /nix/store/xgnn5sg4d86d4ip7frpp3fp5gmh298wi-python-2.7.14/bin/python" to "/nix/store/xgnn5sg4d86d4ip7frpp3fp5gmh298wi-python-2.7.14/bin/python"
checking for references to /build in /nix/store/pgvg4azmr4983lckrrqlzc5fx1p8jm4r-glib-2.56.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/72lmghrxf48hj5chnmczlnrg3vdais2x-glib-2.56.0-devdoc
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/72lmghrxf48hj5chnmczlnrg3vdais2x-glib-2.56.0-devdoc
checking for references to /build in /nix/store/72lmghrxf48hj5chnmczlnrg3vdais2x-glib-2.56.0-devdoc...
/nix/store/hxf2ldpzrj1a0an7ln8k2bgcllw76jzl-glib-2.56.0
/nix/store/79c4a4yhlq72sayw3i98rf5r22j3qs35-man-db-2.7.5
```
