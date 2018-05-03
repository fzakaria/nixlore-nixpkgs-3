From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] macOS closure-size reduction
Date: Thu, 03 May 2018 19:32:54 +0000
Message-ID: <39940.c386410783@nixpkgs.nixlore.dev>
In-Reply-To: <39940@nixpkgs.nixlore.dev>
References: <39940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39940#issuecomment-386410783
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39940&attempt_id=2f99bbed-e465-43bd-b910-f493b2101a25)

Attempted: gettext

The following builds were skipped because they don't evaluate on x86_64-linux: darwin.ICU

Partial log (click to expand)
```
/nix/store/mpvmw5xj8flz1z3yx1qfihg9w2b4bma9-gettext-0.19.8-doc/share/doc/gettext/examples/hello-tcl-tk/autoclean.sh: interpreter directive changed from "/bin/sh" to "/nix/store/n21jinak0jj40sfqnkbbrzv04anhvwa6-bash-4.4-p19/bin/sh"
/nix/store/mpvmw5xj8flz1z3yx1qfihg9w2b4bma9-gettext-0.19.8-doc/share/doc/gettext/examples/hello-perl/autogen.sh: interpreter directive changed from "/bin/sh" to "/nix/store/n21jinak0jj40sfqnkbbrzv04anhvwa6-bash-4.4-p19/bin/sh"
/nix/store/mpvmw5xj8flz1z3yx1qfihg9w2b4bma9-gettext-0.19.8-doc/share/doc/gettext/examples/hello-perl/autoclean.sh: interpreter directive changed from "/bin/sh" to "/nix/store/n21jinak0jj40sfqnkbbrzv04anhvwa6-bash-4.4-p19/bin/sh"
/nix/store/mpvmw5xj8flz1z3yx1qfihg9w2b4bma9-gettext-0.19.8-doc/share/doc/gettext/examples/hello-php/autogen.sh: interpreter directive changed from "/bin/sh" to "/nix/store/n21jinak0jj40sfqnkbbrzv04anhvwa6-bash-4.4-p19/bin/sh"
/nix/store/mpvmw5xj8flz1z3yx1qfihg9w2b4bma9-gettext-0.19.8-doc/share/doc/gettext/examples/hello-php/autoclean.sh: interpreter directive changed from "/bin/sh" to "/nix/store/n21jinak0jj40sfqnkbbrzv04anhvwa6-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/mpvmw5xj8flz1z3yx1qfihg9w2b4bma9-gettext-0.19.8-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/f6zr9csa6xg3vqjdq1x13mj7hgn42l76-gettext-0.19.8-info
strip is /nix/store/dk3mznwzzg2szs9j822821lqvih9n394-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/f6zr9csa6xg3vqjdq1x13mj7hgn42l76-gettext-0.19.8-info
checking for references to /build in /nix/store/f6zr9csa6xg3vqjdq1x13mj7hgn42l76-gettext-0.19.8-info...
```
