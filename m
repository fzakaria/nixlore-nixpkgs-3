From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus-glib: 0.108 -> 0.110
Date: Sat, 12 May 2018 15:03:03 +0000
Message-ID: <38736.c388561094@nixpkgs.nixlore.dev>
In-Reply-To: <38736@nixpkgs.nixlore.dev>
References: <38736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38736#issuecomment-388561094
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38736&attempt_id=be5beca0-7502-44e7-91af-31abaec4ce2d)

Attempted: dbus-glib

Partial log (click to expand)
```
shrinking /nix/store/jv3n5p432dvlcsjxma7jh62b5a6yvkph-dbus-glib-0.110-dev/bin/dbus-binding-tool
gzipping man pages under /nix/store/jv3n5p432dvlcsjxma7jh62b5a6yvkph-dbus-glib-0.110-dev/share/man/
strip is /nix/store/w5sr51ad8kkm1smf8pxz5nfca271vzkw-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jv3n5p432dvlcsjxma7jh62b5a6yvkph-dbus-glib-0.110-dev/lib  /nix/store/jv3n5p432dvlcsjxma7jh62b5a6yvkph-dbus-glib-0.110-dev/bin
patching script interpreter paths in /nix/store/jv3n5p432dvlcsjxma7jh62b5a6yvkph-dbus-glib-0.110-dev
checking for references to /build in /nix/store/jv3n5p432dvlcsjxma7jh62b5a6yvkph-dbus-glib-0.110-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/5i0jlbrz53cm6fqd0j6qwmbi2cj1vlr7-dbus-glib-0.110-devdoc
strip is /nix/store/w5sr51ad8kkm1smf8pxz5nfca271vzkw-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/5i0jlbrz53cm6fqd0j6qwmbi2cj1vlr7-dbus-glib-0.110-devdoc
checking for references to /build in /nix/store/5i0jlbrz53cm6fqd0j6qwmbi2cj1vlr7-dbus-glib-0.110-devdoc...
```
