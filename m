From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgal: 4.11.1 -> 4.12
Date: Thu, 26 Apr 2018 14:28:37 +0000
Message-ID: <39554.c384661238@nixpkgs.nixlore.dev>
In-Reply-To: <39554@nixpkgs.nixlore.dev>
References: <39554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39554#issuecomment-384661238
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39554&attempt_id=b562d621-da5a-4cff-8eeb-aa2b4f2f1924)

Attempted: cgal

Partial log (click to expand)
```
shrinking /nix/store/47b5xl742m6plqira0mminnymbrwnx72-cgal-4.12/lib/libCGAL_Core.so.13.0.2
shrinking /nix/store/47b5xl742m6plqira0mminnymbrwnx72-cgal-4.12/lib/libCGAL.so.13.0.2
gzipping man pages under /nix/store/47b5xl742m6plqira0mminnymbrwnx72-cgal-4.12/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/47b5xl742m6plqira0mminnymbrwnx72-cgal-4.12/lib  /nix/store/47b5xl742m6plqira0mminnymbrwnx72-cgal-4.12/bin
patching script interpreter paths in /nix/store/47b5xl742m6plqira0mminnymbrwnx72-cgal-4.12
/nix/store/47b5xl742m6plqira0mminnymbrwnx72-cgal-4.12/bin/cgal_make_macosx_app: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/47b5xl742m6plqira0mminnymbrwnx72-cgal-4.12/bin/cgal_create_cmake_script: interpreter directive changed from "/bin/bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/47b5xl742m6plqira0mminnymbrwnx72-cgal-4.12/bin/cgal_create_CMakeLists: interpreter directive changed from "/bin/bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/47b5xl742m6plqira0mminnymbrwnx72-cgal-4.12...
```
