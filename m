From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gettext, libiconv: Make setup hook work for cross
Date: Fri, 23 Mar 2018 17:53:55 +0000
Message-ID: <37707.c375749921@nixpkgs.nixlore.dev>
In-Reply-To: <37707@nixpkgs.nixlore.dev>
References: <37707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37707#issuecomment-375749921
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37707&attempt_id=ef2480d7-f335-4763-b847-82c7cdba0cfe)

Attempted: gettext

Partial log (click to expand)
```
/nix/store/ws67llkgx3ws08wrw67ixgf9qrz2j5x2-gettext-0.19.8-doc/share/doc/gettext/examples/hello-c-gnome/autoclean.sh: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/ws67llkgx3ws08wrw67ixgf9qrz2j5x2-gettext-0.19.8-doc/share/doc/gettext/examples/hello-c-gnome/autogen.sh: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/ws67llkgx3ws08wrw67ixgf9qrz2j5x2-gettext-0.19.8-doc/share/doc/gettext/examples/hello-c/autoclean.sh: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/ws67llkgx3ws08wrw67ixgf9qrz2j5x2-gettext-0.19.8-doc/share/doc/gettext/examples/hello-c/autogen.sh: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/ws67llkgx3ws08wrw67ixgf9qrz2j5x2-gettext-0.19.8-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/8lfl5vpwwj1dvqakmw86zslaw2zhmqp6-gettext-0.19.8-info
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/8lfl5vpwwj1dvqakmw86zslaw2zhmqp6-gettext-0.19.8-info
checking for references to /build in /nix/store/8lfl5vpwwj1dvqakmw86zslaw2zhmqp6-gettext-0.19.8-info...
/nix/store/6iwz2pqaaycznylbi38vk0yk2fhyvh3s-gettext-0.19.8
```
