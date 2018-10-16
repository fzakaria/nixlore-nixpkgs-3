From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: 1.0.2 -> 1.0.4
Date: Tue, 16 Oct 2018 06:21:15 +0000
Message-ID: <48522.c430115217@nixpkgs.nixlore.dev>
In-Reply-To: <48522@nixpkgs.nixlore.dev>
References: <48522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48522#issuecomment-430115217
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48522&attempt_id=8acf4865-94d1-4b27-a9df-352aee089bee)

Attempted: flatpak

Partial log (click to expand)
```
shrinking /nix/store/2gxlqasa7mi2i7vd6bahlkrcql68vgkv-flatpak-1.0.4-installedTests/libexec/installed-tests/flatpak/httpcache
shrinking /nix/store/2gxlqasa7mi2i7vd6bahlkrcql68vgkv-flatpak-1.0.4-installedTests/libexec/installed-tests/flatpak/testlibrary
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2gxlqasa7mi2i7vd6bahlkrcql68vgkv-flatpak-1.0.4-installedTests/libexec
patching script interpreter paths in /nix/store/2gxlqasa7mi2i7vd6bahlkrcql68vgkv-flatpak-1.0.4-installedTests
/nix/store/2gxlqasa7mi2i7vd6bahlkrcql68vgkv-flatpak-1.0.4-installedTests/libexec/installed-tests/flatpak/oci-registry-client.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/bndavpczvnb9mmmg8by731a3mgcz3w9g-python3-3.6.6/bin/python"
/nix/store/2gxlqasa7mi2i7vd6bahlkrcql68vgkv-flatpak-1.0.4-installedTests/libexec/installed-tests/flatpak/oci-registry-server.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/bndavpczvnb9mmmg8by731a3mgcz3w9g-python3-3.6.6/bin/python"
/nix/store/2gxlqasa7mi2i7vd6bahlkrcql68vgkv-flatpak-1.0.4-installedTests/libexec/installed-tests/flatpak/http-utils-test-server.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/bndavpczvnb9mmmg8by731a3mgcz3w9g-python3-3.6.6/bin/python"
checking for references to /build in /nix/store/2gxlqasa7mi2i7vd6bahlkrcql68vgkv-flatpak-1.0.4-installedTests...
/nix/store/18a683p6fn3l4wwciabz1cgrhhgr9rw5-flatpak-1.0.4
```
