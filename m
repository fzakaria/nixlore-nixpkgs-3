From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pybind11: init at 2.2.2
Date: Wed, 01 Aug 2018 19:10:45 +0000
Message-ID: <35027.c409688877@nixpkgs.nixlore.dev>
In-Reply-To: <35027@nixpkgs.nixlore.dev>
References: <35027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35027#issuecomment-409688877
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35027&attempt_id=7d2f8d21-5906-4da1-8b3c-cbe1b8efd88f)

Attempted: pybind11

Partial log (click to expand)
```
-- Installing: /nix/store/9dv1may05s8w0x03kc6xzvch6ls5zhxz-pybind-2.2.2/share/cmake/pybind11/pybind11ConfigVersion.cmake
-- Installing: /nix/store/9dv1may05s8w0x03kc6xzvch6ls5zhxz-pybind-2.2.2/share/cmake/pybind11/FindPythonLibsNew.cmake
-- Installing: /nix/store/9dv1may05s8w0x03kc6xzvch6ls5zhxz-pybind-2.2.2/share/cmake/pybind11/pybind11Tools.cmake
-- Installing: /nix/store/9dv1may05s8w0x03kc6xzvch6ls5zhxz-pybind-2.2.2/share/cmake/pybind11/pybind11Targets.cmake
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9dv1may05s8w0x03kc6xzvch6ls5zhxz-pybind-2.2.2
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/9dv1may05s8w0x03kc6xzvch6ls5zhxz-pybind-2.2.2
checking for references to /build in /nix/store/9dv1may05s8w0x03kc6xzvch6ls5zhxz-pybind-2.2.2...
/nix/store/9dv1may05s8w0x03kc6xzvch6ls5zhxz-pybind-2.2.2
```
