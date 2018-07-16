From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: simplify some dependency cycles
Date: Mon, 16 Jul 2018 21:12:59 +0000
Message-ID: <43627.c405383876@nixpkgs.nixlore.dev>
In-Reply-To: <43627@nixpkgs.nixlore.dev>
References: <43627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43627#issuecomment-405383876
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43627&attempt_id=a62ca603-ffd6-48ce-a809-998e4aaee5f4)

Attempted: glib, libffi

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/p7s70nlz0sr296kx393pr4mxfif8snj3-glib-2.56.0-dev
/nix/store/p7s70nlz0sr296kx393pr4mxfif8snj3-glib-2.56.0-dev/bin/glib-gettextize: interpreter directive changed from " /bin/sh" to "/nix/store/xlv8nwq2cbxm2yancb3yk3424ziyb91q-bash-4.4-p23/bin/sh"
/nix/store/p7s70nlz0sr296kx393pr4mxfif8snj3-glib-2.56.0-dev/bin/gdbus-codegen: interpreter directive changed from "/usr/bin/env /nix/store/85f7frkl9amv34wsblmasklhh0s38xra-python-2.7.15/bin/python" to "/nix/store/85f7frkl9amv34wsblmasklhh0s38xra-python-2.7.15/bin/python"
checking for references to /build in /nix/store/p7s70nlz0sr296kx393pr4mxfif8snj3-glib-2.56.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/6703j1rsbns97n50r60rh4cmlx2g2waa-glib-2.56.0-devdoc
strip is /nix/store/h0nc84ybvb8g724fwysvcghh1675wjli-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/6703j1rsbns97n50r60rh4cmlx2g2waa-glib-2.56.0-devdoc
checking for references to /build in /nix/store/6703j1rsbns97n50r60rh4cmlx2g2waa-glib-2.56.0-devdoc...
/nix/store/vs1c6v8f6c1vn0jjb5lq0skcgg41fz7s-glib-2.56.0
/nix/store/s2ppffrlrbv71fmczm08xyghkzk699as-libffi-3.2.1
```
