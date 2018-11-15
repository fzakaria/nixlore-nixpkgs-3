From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: 1.0.4 -> 1.0.5
Date: Thu, 15 Nov 2018 19:35:38 +0000
Message-ID: <50424.c439163455@nixpkgs.nixlore.dev>
In-Reply-To: <50424@nixpkgs.nixlore.dev>
References: <50424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50424#issuecomment-439163455
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50424&attempt_id=a7daf6b3-8fc3-4e03-94be-9575b488970d)

Attempted: flatpak

Partial log (click to expand)
```
shrinking /nix/store/dw174w4akny3rcrpih0ld6h1gmqg2zbi-flatpak-1.0.5-installedTests/libexec/installed-tests/flatpak/httpcache
shrinking /nix/store/dw174w4akny3rcrpih0ld6h1gmqg2zbi-flatpak-1.0.5-installedTests/libexec/installed-tests/flatpak/testlibrary
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dw174w4akny3rcrpih0ld6h1gmqg2zbi-flatpak-1.0.5-installedTests/libexec
patching script interpreter paths in /nix/store/dw174w4akny3rcrpih0ld6h1gmqg2zbi-flatpak-1.0.5-installedTests
/nix/store/dw174w4akny3rcrpih0ld6h1gmqg2zbi-flatpak-1.0.5-installedTests/libexec/installed-tests/flatpak/oci-registry-client.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/bwfygfcdvis9wd1c1v51xwnwhw1hx0a0-python3-3.6.6/bin/python"
/nix/store/dw174w4akny3rcrpih0ld6h1gmqg2zbi-flatpak-1.0.5-installedTests/libexec/installed-tests/flatpak/oci-registry-server.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/bwfygfcdvis9wd1c1v51xwnwhw1hx0a0-python3-3.6.6/bin/python"
/nix/store/dw174w4akny3rcrpih0ld6h1gmqg2zbi-flatpak-1.0.5-installedTests/libexec/installed-tests/flatpak/http-utils-test-server.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/bwfygfcdvis9wd1c1v51xwnwhw1hx0a0-python3-3.6.6/bin/python"
checking for references to /build in /nix/store/dw174w4akny3rcrpih0ld6h1gmqg2zbi-flatpak-1.0.5-installedTests...
/nix/store/6rlixmk2q4vg08y689i99xnylmsvar3n-flatpak-1.0.5
```
