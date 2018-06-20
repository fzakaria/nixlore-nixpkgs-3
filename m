From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxqt.pavucontrol-qt: fix build
Date: Wed, 20 Jun 2018 22:21:43 +0000
Message-ID: <42310.c398916374@nixpkgs.nixlore.dev>
In-Reply-To: <42310@nixpkgs.nixlore.dev>
References: <42310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42310#issuecomment-398916374
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42310&attempt_id=a125c878-23f2-4639-b042-e20be5a70d77)

Attempted: lxqt.lxqt-build-tools

The following builds were skipped because they don't evaluate on x86_64-darwin: lxqt.pavucontrol-qt

Partial log (click to expand)
```
-- Installing: /nix/store/m4566rknz54zjgqlpx8l0b4lj7ipw56c-lxqt-build-tools-0.5.0/share/cmake/lxqt-build-tools/modules/LXQtLibTranslationLoader.cpp.in
-- Installing: /nix/store/m4566rknz54zjgqlpx8l0b4lj7ipw56c-lxqt-build-tools-0.5.0/share/cmake/lxqt-build-tools/modules/LXQtPluginTranslationLoader.cpp.in
-- Installing: /nix/store/m4566rknz54zjgqlpx8l0b4lj7ipw56c-lxqt-build-tools-0.5.0/share/cmake/lxqt-build-tools/modules/Qt5TranslationLoader.cpp.in
-- Installing: /nix/store/m4566rknz54zjgqlpx8l0b4lj7ipw56c-lxqt-build-tools-0.5.0/share/cmake/lxqt-build-tools/modules/LXQtConfigVars.cmake
glibPreFixupPhase
post-installation fixup
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/m4566rknz54zjgqlpx8l0b4lj7ipw56c-lxqt-build-tools-0.5.0
postPatchMkspecs
/nix/store/m4566rknz54zjgqlpx8l0b4lj7ipw56c-lxqt-build-tools-0.5.0
```
