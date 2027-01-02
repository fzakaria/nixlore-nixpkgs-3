From: "yvesf" <yvesf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qcad: 3.32.6.0 -> 27.1.0.0
Date: Sat, 02 Jan 2027 09:55:53 +0000
Message-ID: <610498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610498
X-GitHub-Login: yvesf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102095553.S8w2QVGawqHsosBRWUJ1r3JE7A4W910yO5D_f9tgltc@z>

Switch from Qt 5 and qmake to Qt 6 and CMake, which upstream now targets primarily. With Qt 6, the script bindings are maintained in the separate repositories qtjsapi and qcadjsapi, which are built together with QCAD.

- https://qcad.org/en/changelog/
- https://github.com/qcad/qcad/compare/v3.32.6.0...v27.1.0.0

There are no build instructions for Linux/Qt6 on the qcad website yet https://qcad.org/en/compiling/.

## Things done

- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/610498
base-commit: b7782e86d9a3c8ac1981a5efb2fbc4faaa957323
