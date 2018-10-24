From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.Nuitka: 0.5.25 -> 0.6.0.4
Date: Wed, 24 Oct 2018 11:23:12 +0000
Message-ID: <48993.c432617261@nixpkgs.nixlore.dev>
In-Reply-To: <48993@nixpkgs.nixlore.dev>
References: <48993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48993#issuecomment-432617261
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48993&attempt_id=38c3a756-a1e1-4f66-8b75-2f9334caf2af)

Attempted: python36Packages.Nuitka

Partial log (click to expand)
```
Successfully installed Nuitka-0.6.0.4
/build/Nuitka-0.6.0.4
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/292ahgx2h5hr05zz7v9wbx5dhg3s2v30-python3.6-Nuitka-0.6.0.4
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/292ahgx2h5hr05zz7v9wbx5dhg3s2v30-python3.6-Nuitka-0.6.0.4/lib  /nix/store/292ahgx2h5hr05zz7v9wbx5dhg3s2v30-python3.6-Nuitka-0.6.0.4/bin
patching script interpreter paths in /nix/store/292ahgx2h5hr05zz7v9wbx5dhg3s2v30-python3.6-Nuitka-0.6.0.4
checking for references to /build in /nix/store/292ahgx2h5hr05zz7v9wbx5dhg3s2v30-python3.6-Nuitka-0.6.0.4...
wrapping `/nix/store/292ahgx2h5hr05zz7v9wbx5dhg3s2v30-python3.6-Nuitka-0.6.0.4/bin/nuitka3-run'...
wrapping `/nix/store/292ahgx2h5hr05zz7v9wbx5dhg3s2v30-python3.6-Nuitka-0.6.0.4/bin/nuitka3'...
```
