From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus-glib: 0.108 -> 0.110
Date: Sat, 12 May 2018 15:04:44 +0000
Message-ID: <38736.c388561209@nixpkgs.nixlore.dev>
In-Reply-To: <38736@nixpkgs.nixlore.dev>
References: <38736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38736#issuecomment-388561209
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38736&attempt_id=b0595e16-fb5d-478e-bfec-aa3f9111e289)

Attempted: dbus-glib

Partial log (click to expand)
```
gzipping man pages under /nix/store/wask1vlpxnjsk717q0bkccn38xnrl4x7-dbus-glib-0.110-dev/share/man/
strip is /nix/store/6acxxjiawywkry256piddiskp13j1kl2-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wask1vlpxnjsk717q0bkccn38xnrl4x7-dbus-glib-0.110-dev/lib  /nix/store/wask1vlpxnjsk717q0bkccn38xnrl4x7-dbus-glib-0.110-dev/bin
patching script interpreter paths in /nix/store/wask1vlpxnjsk717q0bkccn38xnrl4x7-dbus-glib-0.110-dev
checking for references to /build in /nix/store/wask1vlpxnjsk717q0bkccn38xnrl4x7-dbus-glib-0.110-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/9qzvv7jspgbzlqws0yw0z944m1glindz-dbus-glib-0.110-devdoc
strip is /nix/store/6acxxjiawywkry256piddiskp13j1kl2-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/9qzvv7jspgbzlqws0yw0z944m1glindz-dbus-glib-0.110-devdoc
checking for references to /build in /nix/store/9qzvv7jspgbzlqws0yw0z944m1glindz-dbus-glib-0.110-devdoc...
/nix/store/1wlgw15bqf0a914nh5gd7fvklgcwr30p-dbus-glib-0.110
```
