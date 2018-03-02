From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 1709 xscreensaver
Date: Fri, 02 Mar 2018 13:48:46 +0000
Message-ID: <36208.c369925177@nixpkgs.nixlore.dev>
In-Reply-To: <36208@nixpkgs.nixlore.dev>
References: <36208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36208#issuecomment-369925177
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36208&attempt_id=0342434c-b600-404a-a45c-80bf8eba6816)

Partial log (click to expand)
```
/nix/store/9ffjwzkx5a25knxdyblik3ykkpnwcxyi-cups-2.2.2-dev/bin/cups-config: interpreter directive changed from "/bin/sh" to "/nix/store/7b94zsymp6g5rzp2pgwhpkw0idjg52x5-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/9ffjwzkx5a25knxdyblik3ykkpnwcxyi-cups-2.2.2-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/63jhdhrjb9waxarxsak4baddznxrjzra-cups-2.2.2-man
gzipping man pages under /nix/store/63jhdhrjb9waxarxsak4baddznxrjzra-cups-2.2.2-man/share/man/
patching script interpreter paths in /nix/store/63jhdhrjb9waxarxsak4baddznxrjzra-cups-2.2.2-man
checking for references to /build in /nix/store/63jhdhrjb9waxarxsak4baddznxrjzra-cups-2.2.2-man...
cannot build derivation '/nix/store/8w3iqd8jvrzfw0kkxiyk4flrwxj2wizf-gtk+-2.24.31.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/gl502466571hx6y3snrncijff34lji8q-libglade-2.6.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ax8lxzyf1ipbn9x78fm2vic528vgq5p7-xscreensaver-5.38.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/ax8lxzyf1ipbn9x78fm2vic528vgq5p7-xscreensaver-5.38.drv' failed
```
