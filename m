From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/89] meson: 0.44.0 -> 0.44.1
Date: Tue, 27 Feb 2018 14:31:51 +0000
Message-ID: <35868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35868
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were performed:

- built on NixOS
- ran `/nix/store/gmkqnpmakl8d4hn4id53ifgnxsjsh9sf-meson-0.44.1/bin/meson -h` got 0 exit code
- ran `/nix/store/gmkqnpmakl8d4hn4id53ifgnxsjsh9sf-meson-0.44.1/bin/meson --help` got 0 exit code
- ran `/nix/store/gmkqnpmakl8d4hn4id53ifgnxsjsh9sf-meson-0.44.1/bin/meson -v` and found version 0.44.1
- ran `/nix/store/gmkqnpmakl8d4hn4id53ifgnxsjsh9sf-meson-0.44.1/bin/meson --version` and found version 0.44.1
- ran `/nix/store/gmkqnpmakl8d4hn4id53ifgnxsjsh9sf-meson-0.44.1/bin/mesonconf -h` got 0 exit code
- ran `/nix/store/gmkqnpmakl8d4hn4id53ifgnxsjsh9sf-meson-0.44.1/bin/mesonconf --help` got 0 exit code
- ran `/nix/store/gmkqnpmakl8d4hn4id53ifgnxsjsh9sf-meson-0.44.1/bin/mesonintrospect -h` got 0 exit code
- ran `/nix/store/gmkqnpmakl8d4hn4id53ifgnxsjsh9sf-meson-0.44.1/bin/mesonintrospect --help` got 0 exit code
- ran `/nix/store/gmkqnpmakl8d4hn4id53ifgnxsjsh9sf-meson-0.44.1/bin/mesontest -h` got 0 exit code
- ran `/nix/store/gmkqnpmakl8d4hn4id53ifgnxsjsh9sf-meson-0.44.1/bin/mesontest --help` got 0 exit code
- ran `/nix/store/gmkqnpmakl8d4hn4id53ifgnxsjsh9sf-meson-0.44.1/bin/wraptool -h` got 0 exit code
- ran `/nix/store/gmkqnpmakl8d4hn4id53ifgnxsjsh9sf-meson-0.44.1/bin/wraptool --help` got 0 exit code
- ran `/nix/store/gmkqnpmakl8d4hn4id53ifgnxsjsh9sf-meson-0.44.1/bin/wraptool -h` and found version 0.44.1
- ran `/nix/store/gmkqnpmakl8d4hn4id53ifgnxsjsh9sf-meson-0.44.1/bin/wraptool --help` and found version 0.44.1
- found 0.44.1 with grep in /nix/store/gmkqnpmakl8d4hn4id53ifgnxsjsh9sf-meson-0.44.1
- found 0.44.1 in filename of file in /nix/store/gmkqnpmakl8d4hn4id53ifgnxsjsh9sf-meson-0.44.1

cc "@mbe @rasendubi"

---
GitHub: https://github.com/NixOS/nixpkgs/pull/35868
base-commit: f3abbf32b06e8ac772316771f2a3a065d9030243
