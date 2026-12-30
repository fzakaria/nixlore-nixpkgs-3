From: "aesxsc" <aesxsc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fulgur: init at 0.1.0
Date: Wed, 30 Dec 2026 19:26:18 +0000
Message-ID: <609541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609541
X-GitHub-Login: aesxsc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230192618.9TwUp0FkuLNI-QDnTJ2d2HU0Xcx56qmQO4-J7ByOaX4@z>

## Description of changes
Initial packaging of [Fulgur](https://github.com/aesxsc/fulgur) `0.1.0` under `pkgs/by-name/fu/fulgur/package.nix` — lossless compressor for files, streams, and directories (CPU build with `FULGUR_CUDA=OFF` for portable Unix/Hydra builds).

- Release tarball: https://github.com/aesxsc/fulgur/releases/tag/v0.1.0
- Includes `passthru.tests.version` (`testers.testVersion`) and `passthru.updateScript` (`nix-update-script`).

## Things done
- [x] Built and tested upstream release tarball on Linux with CMake + Ninja + libarchive
- [x] Follows `pkgs/by-name` layout and RFC 166 formatting

---
GitHub: https://github.com/NixOS/nixpkgs/pull/609541
base-commit: 57fb524b4ff664b9ade9cc8252a3f48b429c7ab7
