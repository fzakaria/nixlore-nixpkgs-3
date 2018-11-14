From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] astroquery: init at 0.3.8
Date: Wed, 14 Nov 2018 18:46:28 +0000
Message-ID: <50360.c438773760@nixpkgs.nixlore.dev>
In-Reply-To: <50360@nixpkgs.nixlore.dev>
References: <50360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50360#issuecomment-438773760
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50360&attempt_id=2e0e0c43-00a2-48fa-8991-aafcda485c48)

Attempted: python36Packages.astroquery

Partial log (click to expand)
```
Successfully installed astroquery-0.3.8
/build/astroquery-0.3.8
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wlf3n3lcckwl0a49g6g5kz9cmr8h9jdx-python3.6-astroquery-0.3.8
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wlf3n3lcckwl0a49g6g5kz9cmr8h9jdx-python3.6-astroquery-0.3.8/lib
patching script interpreter paths in /nix/store/wlf3n3lcckwl0a49g6g5kz9cmr8h9jdx-python3.6-astroquery-0.3.8
checking for references to /build in /nix/store/wlf3n3lcckwl0a49g6g5kz9cmr8h9jdx-python3.6-astroquery-0.3.8...
pytestcachePhase
cannot link '/nix/store/.links/1rvdki2zf23625lnddixs8fli3926w0har0gw36lw0m9jnvsfb6s' to '/nix/store/wlf3n3lcckwl0a49g6g5kz9cmr8h9jdx-python3.6-astroquery-0.3.8/lib/python3.6/site-packages/astroquery/xmatch/core.py': No space left on device
```
