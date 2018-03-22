From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgpg-error: fix on ARM
Date: Thu, 22 Mar 2018 22:33:53 +0000
Message-ID: <37665.c375479537@nixpkgs.nixlore.dev>
In-Reply-To: <37665@nixpkgs.nixlore.dev>
References: <37665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37665#issuecomment-375479537
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37665&attempt_id=b565a740-6ab3-49a6-a347-92e515b8e903)

Attempted: libgpgerror

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/n8x49lkaspzzxb7as5ydzm8kcdwfwwhg-libgpg-error-1.28-dev/bin
patching script interpreter paths in /nix/store/n8x49lkaspzzxb7as5ydzm8kcdwfwwhg-libgpg-error-1.28-dev
/nix/store/n8x49lkaspzzxb7as5ydzm8kcdwfwwhg-libgpg-error-1.28-dev/bin/gpgrt-config: interpreter directive changed from "/bin/sh" to "/nix/store/6gpx0pwc8hspgraxavc57rjryk3jqsnf-bash-4.4-p19/bin/sh"
/nix/store/n8x49lkaspzzxb7as5ydzm8kcdwfwwhg-libgpg-error-1.28-dev/bin/gpg-error-config: interpreter directive changed from "/bin/sh" to "/nix/store/6gpx0pwc8hspgraxavc57rjryk3jqsnf-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/n8x49lkaspzzxb7as5ydzm8kcdwfwwhg-libgpg-error-1.28-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/wj2z22rjlqjpwvw43qs8z1g3dvx6bddq-libgpg-error-1.28-info
strip is /nix/store/fzawmqln44kzgaf4x36h1wycfsamgnnl-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/wj2z22rjlqjpwvw43qs8z1g3dvx6bddq-libgpg-error-1.28-info
checking for references to /build in /nix/store/wj2z22rjlqjpwvw43qs8z1g3dvx6bddq-libgpg-error-1.28-info...
/nix/store/l00y57r11a5bnkc12jmsqy8ydlblpfzf-libgpg-error-1.28
```
