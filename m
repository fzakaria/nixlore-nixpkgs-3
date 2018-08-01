From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pybind11: init at 2.2.2
Date: Wed, 01 Aug 2018 19:11:15 +0000
Message-ID: <35027.c409689003@nixpkgs.nixlore.dev>
In-Reply-To: <35027@nixpkgs.nixlore.dev>
References: <35027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35027#issuecomment-409689003
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35027&attempt_id=2b361f1e-2d5d-49e2-8ffa-3289a6f8e1aa)

Attempted: pybind11

Partial log (click to expand)
```
-- Installing: /nix/store/ksmvmml8b29fkz8r90ncp52rhb0lypgg-pybind-2.2.2/share/cmake/pybind11/pybind11ConfigVersion.cmake
-- Installing: /nix/store/ksmvmml8b29fkz8r90ncp52rhb0lypgg-pybind-2.2.2/share/cmake/pybind11/FindPythonLibsNew.cmake
-- Installing: /nix/store/ksmvmml8b29fkz8r90ncp52rhb0lypgg-pybind-2.2.2/share/cmake/pybind11/pybind11Tools.cmake
-- Installing: /nix/store/ksmvmml8b29fkz8r90ncp52rhb0lypgg-pybind-2.2.2/share/cmake/pybind11/pybind11Targets.cmake
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ksmvmml8b29fkz8r90ncp52rhb0lypgg-pybind-2.2.2
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ksmvmml8b29fkz8r90ncp52rhb0lypgg-pybind-2.2.2
checking for references to /build in /nix/store/ksmvmml8b29fkz8r90ncp52rhb0lypgg-pybind-2.2.2...
/nix/store/ksmvmml8b29fkz8r90ncp52rhb0lypgg-pybind-2.2.2
```
