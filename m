From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sv-lang: 12.2 -> 12.3
Date: Thu, 31 Dec 2026 14:39:24 +0000
Message-ID: <609776.c8256976309@nixpkgs.nixlore.dev>
In-Reply-To: <609776@nixpkgs.nixlore.dev>
References: <609776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609776#issuecomment-8256976309
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 609776`
Commit: `d5d096c704a2504c641f727af74554f5621f0220`

---
### `x86_64-linux`

  ❌ 7 packages failed to build:

- python315Packages.amaranth-boards
- python315Packages.luna-usb
- python315Packages.amaranth-soc
- python315Packages.luna-soc
- python315Packages.amaranth
- python315Packages.yosys
- python315Packages.edalize

  ✅ 18 packages built:

- mcy
- fusesoc
- python314Packages.amaranth-soc
- sby
- yosys (python314Packages.yosys)
- silice
- yosys-ghdl
- python314Packages.luna-soc
- python314Packages.edalize
- python314Packages.amaranth
- python314Packages.amaranth-boards
- python314Packages.luna-usb
- glasgow
- sv-lang
- cynthion (python314Packages.cynthion)
- librelane
- openroad
- yosys-bluespec

---
### `aarch64-linux`

  ❌ 7 packages failed to build:

- python315Packages.amaranth-boards
- python315Packages.yosys
- python315Packages.amaranth
- python315Packages.luna-usb
- python315Packages.luna-soc
- python315Packages.edalize
- python315Packages.amaranth-soc

  ✅ 18 packages built:

- mcy
- python314Packages.amaranth-boards
- python314Packages.amaranth
- sby
- silice
- sv-lang
- yosys (python314Packages.yosys)
- yosys-ghdl
- fusesoc
- python314Packages.edalize
- python314Packages.luna-soc
- python314Packages.amaranth-soc
- cynthion (python314Packages.cynthion)
- librelane
- python314Packages.luna-usb
- glasgow
- openroad
- yosys-bluespec

---
### `aarch64-darwin`

  ❌ 9 packages failed to build:

- python315Packages.amaranth-boards
- python315Packages.luna-soc
- python315Packages.yosys
- python315Packages.amaranth
- python315Packages.luna-usb
- python315Packages.edalize
- glasgow
- python315Packages.amaranth-soc
- cynthion (python314Packages.cynthion)

  ✅ 16 packages built:

- yosys (python314Packages.yosys)
- python314Packages.luna-usb
- python314Packages.edalize
- yosys-ghdl
- python314Packages.amaranth
- sv-lang
- python314Packages.amaranth-soc
- fusesoc
- mcy
- sby
- librelane
- python314Packages.amaranth-boards
- python314Packages.luna-soc
- openroad
- silice
- yosys-bluespec
