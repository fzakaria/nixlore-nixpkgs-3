From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gpgme: 1.10.0 -> 1.11.1
Date: Mon, 23 Apr 2018 21:26:32 +0000
Message-ID: <39369.c383728637@nixpkgs.nixlore.dev>
In-Reply-To: <39369@nixpkgs.nixlore.dev>
References: <39369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39369#issuecomment-383728637
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39369&attempt_id=fdb635b8-8436-4df9-a586-86f80776e3bf)

Attempted: gpgme, systemd

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/jv5mcj34vd7i0c5bixv5c312zg5cwi9q-gpgme-1.11.1-dev/lib  /nix/store/jv5mcj34vd7i0c5bixv5c312zg5cwi9q-gpgme-1.11.1-dev/bin
patching script interpreter paths in /nix/store/jv5mcj34vd7i0c5bixv5c312zg5cwi9q-gpgme-1.11.1-dev
/nix/store/jv5mcj34vd7i0c5bixv5c312zg5cwi9q-gpgme-1.11.1-dev/bin/gpgme-config: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/jv5mcj34vd7i0c5bixv5c312zg5cwi9q-gpgme-1.11.1-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/qpszjpixs0jdkjyn3afwg67d28h3bxyl-gpgme-1.11.1-info
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/qpszjpixs0jdkjyn3afwg67d28h3bxyl-gpgme-1.11.1-info
checking for references to /build in /nix/store/qpszjpixs0jdkjyn3afwg67d28h3bxyl-gpgme-1.11.1-info...
/nix/store/5sbisx2p2qc39h2p1kqvx7l5rxwynwcl-gpgme-1.11.1
/nix/store/q3rcqzh06sz3li8p5wrq8wbzavk6mll5-systemd-237
```
