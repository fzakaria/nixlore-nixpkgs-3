From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.imageio: 1.6 -> 2.4.1
Date: Fri, 26 Oct 2018 12:33:04 +0000
Message-ID: <49147.c433392116@nixpkgs.nixlore.dev>
In-Reply-To: <49147@nixpkgs.nixlore.dev>
References: <49147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49147#issuecomment-433392116
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49147&attempt_id=db60b4fd-cef9-4518-87e5-9e5711628376)

Attempted: python36Packages.imageio

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gyykd3cznrflddljqyqhkgglaaxxh10b-python3.6-imageio-2.4.1
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gyykd3cznrflddljqyqhkgglaaxxh10b-python3.6-imageio-2.4.1/lib  /nix/store/gyykd3cznrflddljqyqhkgglaaxxh10b-python3.6-imageio-2.4.1/bin
patching script interpreter paths in /nix/store/gyykd3cznrflddljqyqhkgglaaxxh10b-python3.6-imageio-2.4.1
checking for references to /build in /nix/store/gyykd3cznrflddljqyqhkgglaaxxh10b-python3.6-imageio-2.4.1...
wrapping `/nix/store/gyykd3cznrflddljqyqhkgglaaxxh10b-python3.6-imageio-2.4.1/bin/imageio_remove_bin'...
wrapping `/nix/store/gyykd3cznrflddljqyqhkgglaaxxh10b-python3.6-imageio-2.4.1/bin/imageio_download_bin'...
pytestcachePhase
/nix/store/gyykd3cznrflddljqyqhkgglaaxxh10b-python3.6-imageio-2.4.1
```
