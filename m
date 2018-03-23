From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: don't add -lintl on musl, either
Date: Fri, 23 Mar 2018 10:01:53 +0000
Message-ID: <37688.c375601503@nixpkgs.nixlore.dev>
In-Reply-To: <37688@nixpkgs.nixlore.dev>
References: <37688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37688#issuecomment-375601503
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37688&attempt_id=2cefacbd-8787-4af7-82db-9dd8fdaf009d)

Attempted: gettext

Partial log (click to expand)
```
/nix/store/a36b038fpfw79ddwrlnbgb3lxhq6mgnj-gettext-0.19.8-doc/share/doc/gettext/examples/hello-c-gnome/autoclean.sh: interpreter directive changed from "/bin/sh" to "/nix/store/raky49nkpdkqyxd02s7qv5wbffnhk1ml-bash-4.4-p19/bin/sh"
/nix/store/a36b038fpfw79ddwrlnbgb3lxhq6mgnj-gettext-0.19.8-doc/share/doc/gettext/examples/hello-c-gnome/autogen.sh: interpreter directive changed from "/bin/sh" to "/nix/store/raky49nkpdkqyxd02s7qv5wbffnhk1ml-bash-4.4-p19/bin/sh"
/nix/store/a36b038fpfw79ddwrlnbgb3lxhq6mgnj-gettext-0.19.8-doc/share/doc/gettext/examples/hello-c/autoclean.sh: interpreter directive changed from "/bin/sh" to "/nix/store/raky49nkpdkqyxd02s7qv5wbffnhk1ml-bash-4.4-p19/bin/sh"
/nix/store/a36b038fpfw79ddwrlnbgb3lxhq6mgnj-gettext-0.19.8-doc/share/doc/gettext/examples/hello-c/autogen.sh: interpreter directive changed from "/bin/sh" to "/nix/store/raky49nkpdkqyxd02s7qv5wbffnhk1ml-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/a36b038fpfw79ddwrlnbgb3lxhq6mgnj-gettext-0.19.8-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/dxyf8qkkgp9q4fbcxm3gazz4555i982v-gettext-0.19.8-info
strip is /nix/store/ry8fzbr5myz674sif6804xvw7555m7jd-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/dxyf8qkkgp9q4fbcxm3gazz4555i982v-gettext-0.19.8-info
checking for references to /build in /nix/store/dxyf8qkkgp9q4fbcxm3gazz4555i982v-gettext-0.19.8-info...
/nix/store/z3h1kww8s3mfdkdsfkh2xi04dwldyjjh-gettext-0.19.8
```
