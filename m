From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: use tested version when `doCheckByDefault` is set
Date: Tue, 24 Jul 2018 13:31:28 +0000
Message-ID: <43702.c407407463@nixpkgs.nixlore.dev>
In-Reply-To: <43702@nixpkgs.nixlore.dev>
References: <43702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43702#issuecomment-407407463
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43702&attempt_id=7f5789d8-9d66-4fff-93e1-c3fd36f36276)

Attempted: glib

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/rqxiwa8937dsb0nrfckxqw183b138wq1-glib-2.56.0-dev/lib  /nix/store/rqxiwa8937dsb0nrfckxqw183b138wq1-glib-2.56.0-dev/bin
patching script interpreter paths in /nix/store/rqxiwa8937dsb0nrfckxqw183b138wq1-glib-2.56.0-dev
/nix/store/rqxiwa8937dsb0nrfckxqw183b138wq1-glib-2.56.0-dev/bin/glib-gettextize: interpreter directive changed from " /bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
/nix/store/rqxiwa8937dsb0nrfckxqw183b138wq1-glib-2.56.0-dev/bin/gdbus-codegen: interpreter directive changed from "/usr/bin/env /nix/store/q7gf377hxdvf8jpiq8zv9cbs7awmw10r-python-2.7.15/bin/python" to "/nix/store/q7gf377hxdvf8jpiq8zv9cbs7awmw10r-python-2.7.15/bin/python"
checking for references to /build in /nix/store/rqxiwa8937dsb0nrfckxqw183b138wq1-glib-2.56.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/gpgz35j93wii2j8cxyj0d0vd5kjbsbyw-glib-2.56.0-devdoc
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/gpgz35j93wii2j8cxyj0d0vd5kjbsbyw-glib-2.56.0-devdoc
checking for references to /build in /nix/store/gpgz35j93wii2j8cxyj0d0vd5kjbsbyw-glib-2.56.0-devdoc...
/nix/store/iknmm0j6zwnjn4a58kdb4ikqqcrw3vd7-glib-2.56.0
```
