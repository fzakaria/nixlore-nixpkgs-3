From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: 0.19.8 -> 0.19.8.1
Date: Thu, 08 Mar 2018 17:44:24 +0000
Message-ID: <36530.c371565513@nixpkgs.nixlore.dev>
In-Reply-To: <36530@nixpkgs.nixlore.dev>
References: <36530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36530#issuecomment-371565513
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36530&attempt_id=c9c33c08-731a-4de9-9e8f-98219b5e55cf)

Partial log (click to expand)
```
/nix/store/0i9znv5nqfhfjl6yd85j73ijmjd2hi8n-gettext-0.19.8.1-doc/share/doc/gettext/examples/hello-c-gnome/autoclean.sh: interpreter directive changed from "/bin/sh" to "/nix/store/nfpqz3dmk3b3nv0hwxbgs2fr54da8k3s-bash-4.4-p12/bin/sh"
/nix/store/0i9znv5nqfhfjl6yd85j73ijmjd2hi8n-gettext-0.19.8.1-doc/share/doc/gettext/examples/hello-c-gnome/autogen.sh: interpreter directive changed from "/bin/sh" to "/nix/store/nfpqz3dmk3b3nv0hwxbgs2fr54da8k3s-bash-4.4-p12/bin/sh"
/nix/store/0i9znv5nqfhfjl6yd85j73ijmjd2hi8n-gettext-0.19.8.1-doc/share/doc/gettext/examples/hello-c/autoclean.sh: interpreter directive changed from "/bin/sh" to "/nix/store/nfpqz3dmk3b3nv0hwxbgs2fr54da8k3s-bash-4.4-p12/bin/sh"
/nix/store/0i9znv5nqfhfjl6yd85j73ijmjd2hi8n-gettext-0.19.8.1-doc/share/doc/gettext/examples/hello-c/autogen.sh: interpreter directive changed from "/bin/sh" to "/nix/store/nfpqz3dmk3b3nv0hwxbgs2fr54da8k3s-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/0i9znv5nqfhfjl6yd85j73ijmjd2hi8n-gettext-0.19.8.1-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/mp8bllib35famx9c4v06v8wna7x2f2s0-gettext-0.19.8.1-info
strip is /nix/store/xsalncjlzy4igxkpzj9c6wp3q0ixmjfm-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/mp8bllib35famx9c4v06v8wna7x2f2s0-gettext-0.19.8.1-info
checking for references to /build in /nix/store/mp8bllib35famx9c4v06v8wna7x2f2s0-gettext-0.19.8.1-info...
/nix/store/rar8qp4mh93i1ahm8aca6mgkma0h8qpg-gettext-0.19.8.1
```
