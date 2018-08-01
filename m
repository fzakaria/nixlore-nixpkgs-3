From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pybind11: init at 2.2.2
Date: Wed, 01 Aug 2018 19:10:52 +0000
Message-ID: <35027.c409688908@nixpkgs.nixlore.dev>
In-Reply-To: <35027@nixpkgs.nixlore.dev>
References: <35027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35027#issuecomment-409688908
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35027&attempt_id=06bdaa9b-6cb8-406a-bde3-d9a2e2e27885)

Attempted: pybind11

Partial log (click to expand)
```
-- Installing: /nix/store/9yp6crr8r0rw60b611r6cp142a5qrj05-pybind-2.2.2/include/pybind11/complex.h
-- Installing: /nix/store/9yp6crr8r0rw60b611r6cp142a5qrj05-pybind-2.2.2/share/cmake/pybind11/pybind11Config.cmake
-- Installing: /nix/store/9yp6crr8r0rw60b611r6cp142a5qrj05-pybind-2.2.2/share/cmake/pybind11/pybind11ConfigVersion.cmake
-- Installing: /nix/store/9yp6crr8r0rw60b611r6cp142a5qrj05-pybind-2.2.2/share/cmake/pybind11/FindPythonLibsNew.cmake
-- Installing: /nix/store/9yp6crr8r0rw60b611r6cp142a5qrj05-pybind-2.2.2/share/cmake/pybind11/pybind11Tools.cmake
-- Installing: /nix/store/9yp6crr8r0rw60b611r6cp142a5qrj05-pybind-2.2.2/share/cmake/pybind11/pybind11Targets.cmake
post-installation fixup
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/9yp6crr8r0rw60b611r6cp142a5qrj05-pybind-2.2.2
/nix/store/9yp6crr8r0rw60b611r6cp142a5qrj05-pybind-2.2.2
```
