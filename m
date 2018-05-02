From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus: 1.12.6 -> 1.12.8
Date: Wed, 02 May 2018 23:53:46 +0000
Message-ID: <39897.c386155966@nixpkgs.nixlore.dev>
In-Reply-To: <39897@nixpkgs.nixlore.dev>
References: <39897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39897#issuecomment-386155966
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39897&attempt_id=45069a38-00d9-40d3-9ace-1559020588e8)

Attempted: dbus

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/9yryd78fbdci7wmlm7l4a3aj1bjql4hf-dbus-1.12.8-lib/lib
patching script interpreter paths in /nix/store/9yryd78fbdci7wmlm7l4a3aj1bjql4hf-dbus-1.12.8-lib
checking for references to /build in /nix/store/9yryd78fbdci7wmlm7l4a3aj1bjql4hf-dbus-1.12.8-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/icd0z99fjns69rr2i92v9lc5arshj75g-dbus-1.12.8-doc
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/icd0z99fjns69rr2i92v9lc5arshj75g-dbus-1.12.8-doc
checking for references to /build in /nix/store/icd0z99fjns69rr2i92v9lc5arshj75g-dbus-1.12.8-doc...
Moving /nix/store/3197rjclvqcm7x2crwbv874g3xv1r3dx-dbus-1.12.8/bin/dbus-launch to /nix/store/9yryd78fbdci7wmlm7l4a3aj1bjql4hf-dbus-1.12.8-lib/bin/dbus-launch
rmdir: failed to remove '/nix/store/3197rjclvqcm7x2crwbv874g3xv1r3dx-dbus-1.12.8/bin': Directory not empty
/nix/store/3197rjclvqcm7x2crwbv874g3xv1r3dx-dbus-1.12.8
```
