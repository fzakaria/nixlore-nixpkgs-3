From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastjet: 3.3.0 -> 3.3.1
Date: Thu, 26 Apr 2018 13:22:16 +0000
Message-ID: <39548.c384638884@nixpkgs.nixlore.dev>
In-Reply-To: <39548@nixpkgs.nixlore.dev>
References: <39548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39548#issuecomment-384638884
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39548&attempt_id=b2e3dd29-960c-4fe4-9f06-54b5658baf55)

Attempted: fastjet

Partial log (click to expand)
```
shrinking /nix/store/c9mwz0cianm7gz06842ddya5gb5wchfs-fastjet-3.3.1/lib/libfastjetplugins.so.0.0.0
shrinking /nix/store/c9mwz0cianm7gz06842ddya5gb5wchfs-fastjet-3.3.1/lib/libsiscone_spherical.so.0.0.0
shrinking /nix/store/c9mwz0cianm7gz06842ddya5gb5wchfs-fastjet-3.3.1/lib/libsiscone.so.0.0.0
shrinking /nix/store/c9mwz0cianm7gz06842ddya5gb5wchfs-fastjet-3.3.1/lib/libfastjet.so.0.0.0
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c9mwz0cianm7gz06842ddya5gb5wchfs-fastjet-3.3.1/lib  /nix/store/c9mwz0cianm7gz06842ddya5gb5wchfs-fastjet-3.3.1/bin
patching script interpreter paths in /nix/store/c9mwz0cianm7gz06842ddya5gb5wchfs-fastjet-3.3.1
/nix/store/c9mwz0cianm7gz06842ddya5gb5wchfs-fastjet-3.3.1/bin/fastjet-config: interpreter directive changed from "/bin/bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/c9mwz0cianm7gz06842ddya5gb5wchfs-fastjet-3.3.1...
/nix/store/c9mwz0cianm7gz06842ddya5gb5wchfs-fastjet-3.3.1
```
