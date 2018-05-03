From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] macOS closure-size reduction
Date: Thu, 03 May 2018 20:17:44 +0000
Message-ID: <39940.c386422946@nixpkgs.nixlore.dev>
In-Reply-To: <39940@nixpkgs.nixlore.dev>
References: <39940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39940#issuecomment-386422946
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39940&attempt_id=0214cb24-a3b4-44ef-8b9a-b46c4aaf0152)

Attempted: gettext

The following builds were skipped because they don't evaluate on aarch64-linux: darwin.ICU

Partial log (click to expand)
```
/nix/store/dg9n8k74w3x2rvbgg8jjb32j79xdv60x-gettext-0.19.8-doc/share/doc/gettext/examples/hello-c-gnome/autoclean.sh: interpreter directive changed from "/bin/sh" to "/nix/store/9zjrdnwcab54f7azxx0gafwwxb71x1gr-bash-4.4-p19/bin/sh"
/nix/store/dg9n8k74w3x2rvbgg8jjb32j79xdv60x-gettext-0.19.8-doc/share/doc/gettext/examples/hello-c-gnome/autogen.sh: interpreter directive changed from "/bin/sh" to "/nix/store/9zjrdnwcab54f7azxx0gafwwxb71x1gr-bash-4.4-p19/bin/sh"
/nix/store/dg9n8k74w3x2rvbgg8jjb32j79xdv60x-gettext-0.19.8-doc/share/doc/gettext/examples/hello-c/autoclean.sh: interpreter directive changed from "/bin/sh" to "/nix/store/9zjrdnwcab54f7azxx0gafwwxb71x1gr-bash-4.4-p19/bin/sh"
/nix/store/dg9n8k74w3x2rvbgg8jjb32j79xdv60x-gettext-0.19.8-doc/share/doc/gettext/examples/hello-c/autogen.sh: interpreter directive changed from "/bin/sh" to "/nix/store/9zjrdnwcab54f7azxx0gafwwxb71x1gr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/dg9n8k74w3x2rvbgg8jjb32j79xdv60x-gettext-0.19.8-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/2q8f3hgbyal6b1c4yr6szin65aj726cr-gettext-0.19.8-info
strip is /nix/store/ly95c6g0fijn16hhvzz8y3a0ap3qdyh1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/2q8f3hgbyal6b1c4yr6szin65aj726cr-gettext-0.19.8-info
checking for references to /build in /nix/store/2q8f3hgbyal6b1c4yr6szin65aj726cr-gettext-0.19.8-info...
/nix/store/q2hfprm39kj6pd9341v4dlqc0d0frr78-gettext-0.19.8
```
