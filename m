From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: 1.0.2 -> 1.0.4
Date: Tue, 16 Oct 2018 06:21:04 +0000
Message-ID: <48522.c430115177@nixpkgs.nixlore.dev>
In-Reply-To: <48522@nixpkgs.nixlore.dev>
References: <48522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48522#issuecomment-430115177
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48522&attempt_id=294c51a6-c383-41d6-98ee-ebce4cc18a2e)

Attempted: flatpak

Partial log (click to expand)
```
shrinking /nix/store/2l5phph000kxlwnm3a6kf1wimsilj5dh-flatpak-1.0.4-installedTests/libexec/installed-tests/flatpak/httpcache
shrinking /nix/store/2l5phph000kxlwnm3a6kf1wimsilj5dh-flatpak-1.0.4-installedTests/libexec/installed-tests/flatpak/testlibrary
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2l5phph000kxlwnm3a6kf1wimsilj5dh-flatpak-1.0.4-installedTests/libexec
patching script interpreter paths in /nix/store/2l5phph000kxlwnm3a6kf1wimsilj5dh-flatpak-1.0.4-installedTests
/nix/store/2l5phph000kxlwnm3a6kf1wimsilj5dh-flatpak-1.0.4-installedTests/libexec/installed-tests/flatpak/oci-registry-client.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/nrl0l79a48924xb0897ap572xf29ciir-python3-3.6.6/bin/python"
/nix/store/2l5phph000kxlwnm3a6kf1wimsilj5dh-flatpak-1.0.4-installedTests/libexec/installed-tests/flatpak/oci-registry-server.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/nrl0l79a48924xb0897ap572xf29ciir-python3-3.6.6/bin/python"
/nix/store/2l5phph000kxlwnm3a6kf1wimsilj5dh-flatpak-1.0.4-installedTests/libexec/installed-tests/flatpak/http-utils-test-server.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/nrl0l79a48924xb0897ap572xf29ciir-python3-3.6.6/bin/python"
checking for references to /build in /nix/store/2l5phph000kxlwnm3a6kf1wimsilj5dh-flatpak-1.0.4-installedTests...
/nix/store/gnf6k1cm7ddsbflp1r8cl1njip27hyf6-flatpak-1.0.4
```
