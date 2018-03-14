From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.26_=E2=86=92_3.28?=
Date: Wed, 14 Mar 2018 03:14:46 +0000
Message-ID: <36893.c372890962@nixpkgs.nixlore.dev>
In-Reply-To: <36893@nixpkgs.nixlore.dev>
References: <36893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36893#issuecomment-372890962
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36893&attempt_id=07466cee-ee67-464f-a109-e09252c35908)

Attempted: glib-networking

Partial log (click to expand)
```
Installing /private/tmp/nix-build-glib-networking-2.56.0.drv-0/glib-networking-2.56.0/build/tls/tests/pkcs11-slot.test to /nix/store/g1iay3k75ag92fdgb50140i651392l58-glib-networking-2.56.0/share/installed-tests/glib-networking
Running custom install script '/nix/store/lvyjha5gq7a0dllynjj9i21fk88kvs88-python3-3.6.4/bin/python3.6m /nix/store/5h56gdp7fkz9fdzdmpq2fmd4krdgjral-meson-0.44.0/bin/meson --internal gettext install --subdir=po --localedir=share/locale --pkgname=glib-networking'
Running custom install script '/private/tmp/nix-build-glib-networking-2.56.0.drv-0/glib-networking-2.56.0/meson_post_install.py /nix/store/g1iay3k75ag92fdgb50140i651392l58-glib-networking-2.56.0/lib/gio/modules'
glibPreFixupPhase
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/g1iay3k75ag92fdgb50140i651392l58-glib-networking-2.56.0/lib  /nix/store/g1iay3k75ag92fdgb50140i651392l58-glib-networking-2.56.0/libexec
patching script interpreter paths in /nix/store/g1iay3k75ag92fdgb50140i651392l58-glib-networking-2.56.0
/nix/store/g1iay3k75ag92fdgb50140i651392l58-glib-networking-2.56.0
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
```
