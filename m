From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bubblewrap: 0.2.1 -> 0.3.0
Date: Sat, 14 Jul 2018 08:13:30 +0000
Message-ID: <43480.c405007794@nixpkgs.nixlore.dev>
In-Reply-To: <43480@nixpkgs.nixlore.dev>
References: <43480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43480#issuecomment-405007794
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43480&attempt_id=abf8e21b-235e-4dc4-a814-dcf35d852372)

Attempted: flatpak

Partial log (click to expand)
```
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/x5fq9s4fjx21y4zdyxagf62w50bq7x8b-flatpak-0.99.2-doc
checking for references to /build in /nix/store/x5fq9s4fjx21y4zdyxagf62w50bq7x8b-flatpak-0.99.2-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/dzyama7gg53w90bg6bl7589kp17gl3i4-flatpak-0.99.2-installedTests
shrinking /nix/store/dzyama7gg53w90bg6bl7589kp17gl3i4-flatpak-0.99.2-installedTests/libexec/installed-tests/flatpak/testlibrary
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dzyama7gg53w90bg6bl7589kp17gl3i4-flatpak-0.99.2-installedTests/libexec
patching script interpreter paths in /nix/store/dzyama7gg53w90bg6bl7589kp17gl3i4-flatpak-0.99.2-installedTests
checking for references to /build in /nix/store/dzyama7gg53w90bg6bl7589kp17gl3i4-flatpak-0.99.2-installedTests...
/nix/store/62pprxkw6idlf7nii48z9y87m6hs50as-flatpak-0.99.2
```
