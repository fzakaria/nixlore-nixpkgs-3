From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gettext, libiconv: Make setup hook work for cross
Date: Fri, 23 Mar 2018 17:25:03 +0000
Message-ID: <37707.c375740794@nixpkgs.nixlore.dev>
In-Reply-To: <37707@nixpkgs.nixlore.dev>
References: <37707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37707#issuecomment-375740794
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37707&attempt_id=749a8cf4-c217-4103-9c78-4177e712913e)

Attempted: gettext

Partial log (click to expand)
```
/nix/store/a1jc3c16z0is4z9p9j93ivmhfh0yyx17-gettext-0.19.8-doc/share/doc/gettext/examples/hello-tcl/autogen.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/a1jc3c16z0is4z9p9j93ivmhfh0yyx17-gettext-0.19.8-doc/share/doc/gettext/examples/hello-objc-gnome/autoclean.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/a1jc3c16z0is4z9p9j93ivmhfh0yyx17-gettext-0.19.8-doc/share/doc/gettext/examples/hello-objc-gnome/autogen.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/a1jc3c16z0is4z9p9j93ivmhfh0yyx17-gettext-0.19.8-doc/share/doc/gettext/examples/hello-c++-wxwidgets/autoclean.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/a1jc3c16z0is4z9p9j93ivmhfh0yyx17-gettext-0.19.8-doc/share/doc/gettext/examples/hello-c++-wxwidgets/autogen.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /tmp/nix-build-gettext-0.19.8.drv-0 in /nix/store/a1jc3c16z0is4z9p9j93ivmhfh0yyx17-gettext-0.19.8-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/w7mlzmm2yf6mh5qkyd39jf5y1hfrijbi-gettext-0.19.8-info
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/w7mlzmm2yf6mh5qkyd39jf5y1hfrijbi-gettext-0.19.8-info
checking for references to /tmp/nix-build-gettext-0.19.8.drv-0 in /nix/store/w7mlzmm2yf6mh5qkyd39jf5y1hfrijbi-gettext-0.19.8-info...
```
