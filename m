From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pywatchman: 1.3.0 -> 1.4.1
Date: Thu, 30 Aug 2018 15:47:20 +0000
Message-ID: <45732.c417367984@nixpkgs.nixlore.dev>
In-Reply-To: <45732@nixpkgs.nixlore.dev>
References: <45732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45732#issuecomment-417367984
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45732&attempt_id=5a124d7a-1ef2-4558-9cf7-ca5064daffd4)

Attempted: python2.pkgs.pywatchman, python3.pkgs.pywatchman

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/kvvcc39frhg3kb2ryhsyiliqpknnn9li-python3.6-pywatchman-1.4.1
shrinking /nix/store/kvvcc39frhg3kb2ryhsyiliqpknnn9li-python3.6-pywatchman-1.4.1/lib/python3.6/site-packages/pywatchman/bser.cpython-36m-aarch64-linux-gnu.so
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kvvcc39frhg3kb2ryhsyiliqpknnn9li-python3.6-pywatchman-1.4.1/lib  /nix/store/kvvcc39frhg3kb2ryhsyiliqpknnn9li-python3.6-pywatchman-1.4.1/bin
patching script interpreter paths in /nix/store/kvvcc39frhg3kb2ryhsyiliqpknnn9li-python3.6-pywatchman-1.4.1
checking for references to /build in /nix/store/kvvcc39frhg3kb2ryhsyiliqpknnn9li-python3.6-pywatchman-1.4.1...
wrapping `/nix/store/kvvcc39frhg3kb2ryhsyiliqpknnn9li-python3.6-pywatchman-1.4.1/bin/watchman-make'...
wrapping `/nix/store/kvvcc39frhg3kb2ryhsyiliqpknnn9li-python3.6-pywatchman-1.4.1/bin/watchman-wait'...
/nix/store/99gsqhk8v7437bky1ls3fdshzmz87cms-python2.7-pywatchman-1.4.1
/nix/store/kvvcc39frhg3kb2ryhsyiliqpknnn9li-python3.6-pywatchman-1.4.1
```
