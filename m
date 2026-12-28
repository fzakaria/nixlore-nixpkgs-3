From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] abseil-cpp_2026*: add {cmake,pkg}ConfigModules and tests
Date: Mon, 28 Dec 2026 14:29:37 +0000
Message-ID: <608481.c8153541111@nixpkgs.nixlore.dev>
In-Reply-To: <608481@nixpkgs.nixlore.dev>
References: <608481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608481#issuecomment-8153541111
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 608481 --additional-package abseil-cpp_202601.tests --additional-package abseil-cpp_202608.tests --additional-package abseil-cpp_202605.tests`
Commit: `a9401c313911e1d5a21c180ed415e6378f5adbfc`

---
### `x86_64-linux`

  ✅ 6 tests built:

- abseil-cpp_202601.tests.cmake-config
- abseil-cpp_202601.tests.pkg-config
- abseil-cpp_202605.tests.pkg-config
- abseil-cpp_202605.tests.cmake-config
- abseil-cpp_202608.tests.pkg-config
- abseil-cpp_202608.tests.cmake-config

  ✅ 9 packages built:

- haskellPackages.Allure
- haskellPackages.sdl2-cairo
- haskellPackages.sdl2-gfx
- haskellPackages.sdl2-ttf
- haskellPackages.sdl2
- haskellPackages.aoc
- haskellPackages.LambdaHack
- haskellPackages.sdl-try-drivers
- haskellPackages.dear-imgui
