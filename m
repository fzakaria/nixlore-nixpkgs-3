From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt.qtermwidget: 0.8.0 -> 0.9.0
Date: Sat, 23 Jun 2018 20:19:36 +0000
Message-ID: <42457.c399706748@nixpkgs.nixlore.dev>
In-Reply-To: <42457@nixpkgs.nixlore.dev>
References: <42457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42457#issuecomment-399706748
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42457&attempt_id=a5e49da4-32ec-458f-b582-1a94a2703f30)

Attempted: lxqt.qtermwidget

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/irl4a3s9ph5q62c55h5f0i7vfjl9rn0j-qtermwidget-0.9.0
shrinking /nix/store/irl4a3s9ph5q62c55h5f0i7vfjl9rn0j-qtermwidget-0.9.0/lib/libqtermwidget5.so.0.9.0
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/irl4a3s9ph5q62c55h5f0i7vfjl9rn0j-qtermwidget-0.9.0/lib
patching script interpreter paths in /nix/store/irl4a3s9ph5q62c55h5f0i7vfjl9rn0j-qtermwidget-0.9.0
checking for references to /build in /nix/store/irl4a3s9ph5q62c55h5f0i7vfjl9rn0j-qtermwidget-0.9.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/irl4a3s9ph5q62c55h5f0i7vfjl9rn0j-qtermwidget-0.9.0
```
