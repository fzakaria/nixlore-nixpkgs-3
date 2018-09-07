From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deepin-mutter: init at 3.20.34
Date: Fri, 07 Sep 2018 13:44:53 +0000
Message-ID: <46315.c419443907@nixpkgs.nixlore.dev>
In-Reply-To: <46315@nixpkgs.nixlore.dev>
References: <46315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46315#issuecomment-419443907
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46315&attempt_id=da078e4a-da56-4e1c-beae-79ee5102f909)

Attempted: clutter, cogl

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Removing /nix/store/w4i7nq4bcvfz3wm1pqv4lj7k4lafijqp-clutter-1.26.2/share/gtk-doc
rmdir: failed to remove '/nix/store/w4i7nq4bcvfz3wm1pqv4lj7k4lafijqp-clutter-1.26.2/share': Directory not empty
shrinking RPATHs of ELF executables and libraries in /nix/store/w4i7nq4bcvfz3wm1pqv4lj7k4lafijqp-clutter-1.26.2
shrinking /nix/store/w4i7nq4bcvfz3wm1pqv4lj7k4lafijqp-clutter-1.26.2/lib/libclutter-1.0.so.0.2600.2
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w4i7nq4bcvfz3wm1pqv4lj7k4lafijqp-clutter-1.26.2/lib
patching script interpreter paths in /nix/store/w4i7nq4bcvfz3wm1pqv4lj7k4lafijqp-clutter-1.26.2
checking for references to /build in /nix/store/w4i7nq4bcvfz3wm1pqv4lj7k4lafijqp-clutter-1.26.2...
```
