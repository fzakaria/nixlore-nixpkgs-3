From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf_{25,27,29,30,31,32}: fix build with clang 22+
Date: Mon, 28 Dec 2026 16:32:28 +0000
Message-ID: <607855.c8156991574@nixpkgs.nixlore.dev>
In-Reply-To: <607855@nixpkgs.nixlore.dev>
References: <607855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607855#issuecomment-8156991574
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · f9fdaf85cdddb945ada12e188faee8b9a635082c → 3bfc174d7964edceeb6b3bec96484e3b68e66a3e
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base f9fdaf85cdddb945ada12e188faee8b9a635082c --head 3bfc174d7964edceeb6b3bec96484e3b68e66a3e
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

❌ → ❌ · 3 packages
- `interactive-html-bom-inti-cmnb`
- `ki-ng`
- `or-tools`

🚫 → 🚫 · 6 packages
- `kibot`
- `librelane`
- `openroad`
- `python314Packages.ortools`
- `python314Packages.slothy`
- `slothy`

✅ → ✅ · 49 packages (45 unique)
- `anki.tests.anki-sync-server`
- `anki`
- `atopile` = `python314Packages.atopile`
- `dependency-track.tests.dependency-track`
- `dependency-track`
- `dino`
- `dumpyara.tests.requiredTools`
- `dumpyara`
- `interactive-html-bom`
- `kaidan.tests.kaidan`
- `kaidan`
- `kicad-small`
- `kicad-testing-small`
- `kicad-testing`
- `kicad-unstable-small`
- `kicad-unstable`
- `kicad`
- `libomemo-c`
- `mnemosyne`
- `mysql-shell_9` = `mysql-shell-innovation`
- `mysql-shell` = `mysql-shell_8`
- `padne` = `python314Packages.padne`
- `protobuf_25`
- `protobuf_27`
- `protobuf_29`
- `protobuf_30`
- `protobuf_31`
- `protobuf_32`
- `psi-plus.tests.webengine`
- `psi-plus`
- `python314Packages.kiauto`
- `python314Packages.kicad`
- `python314Packages.kicadcliwrapper`
- `python314Packages.protobuf4`
- `python314Packages.protobuf5`
- `python314Packages.pyluwen`
- `python314Packages.tt-flash`
- `python315Packages.protobuf4`
- `python315Packages.protobuf5`
- `python315Packages.pyluwen`
- `qxmpp`
- `tt-burnin`
- `tt-smi`
- `tt-system-tools`
- `tt-topology`

### `aarch64-linux`

❌ → ❌ · 3 packages
- `interactive-html-bom-inti-cmnb`
- `ki-ng`
- `or-tools`

🚫 → 🚫 · 6 packages
- `kibot`
- `librelane`
- `openroad`
- `python314Packages.ortools`
- `python314Packages.slothy`
- `slothy`

✅ → ✅ · 49 packages (45 unique)
- `anki.tests.anki-sync-server`
- `anki`
- `atopile` = `python314Packages.atopile`
- `dependency-track.tests.dependency-track`
- `dependency-track`
- `dino`
- `dumpyara.tests.requiredTools`
- `dumpyara`
- `interactive-html-bom`
- `kaidan.tests.kaidan`
- `kaidan`
- `kicad-small`
- `kicad-testing-small`
- `kicad-testing`
- `kicad-unstable-small`
- `kicad-unstable`
- `kicad`
- `libomemo-c`
- `mnemosyne`
- `mysql-shell_9` = `mysql-shell-innovation`
- `mysql-shell` = `mysql-shell_8`
- `padne` = `python314Packages.padne`
- `protobuf_25`
- `protobuf_27`
- `protobuf_29`
- `protobuf_30`
- `protobuf_31`
- `protobuf_32`
- `psi-plus.tests.webengine`
- `psi-plus`
- `python314Packages.kiauto`
- `python314Packages.kicad`
- `python314Packages.kicadcliwrapper`
- `python314Packages.protobuf4`
- `python314Packages.protobuf5`
- `python314Packages.pyluwen`
- `python314Packages.tt-flash`
- `python315Packages.protobuf4`
- `python315Packages.protobuf5`
- `python315Packages.pyluwen`
- `qxmpp`
- `tt-burnin`
- `tt-smi`
- `tt-system-tools`
- `tt-topology`

### `aarch64-darwin`

🚫 → ❌ · 2 packages
- `ki-ng`
- `python314Packages.ortools`

❌ → ❌ · 1 package
- `protobuf_32`

🚫 → 🚫 · 4 packages
- `librelane`
- `openroad`
- `python314Packages.slothy`
- `slothy`

🚫 → ✅ · 18 packages (16 unique)
- `anki`
- `dependency-track`
- `libomemo-c`
- `mnemosyne`
- `mysql-shell_9` = `mysql-shell-innovation`
- `mysql-shell` = `mysql-shell_8`
- `or-tools`
- `python314Packages.protobuf4`
- `python314Packages.protobuf5`
- `python314Packages.pyluwen`
- `python314Packages.tt-flash`
- `python315Packages.protobuf4`
- `python315Packages.protobuf5`
- `python315Packages.pyluwen`
- `tt-burnin`
- `tt-topology`

❌ → ✅ · 5 packages
- `protobuf_25`
- `protobuf_27`
- `protobuf_29`
- `protobuf_30`
- `protobuf_31`

🚫 → ❔ · 1 package
- `anki.tests.anki-sync-server`

❔ → ❔ · 1 package
- `dependency-track.tests.dependency-track`
