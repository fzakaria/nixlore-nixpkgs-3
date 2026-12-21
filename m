From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vulkan-tools: fix runtime library loading and vkcubepp on Wayland, add mock driver output and test
Date: Mon, 21 Dec 2026 14:12:34 +0000
Message-ID: <605492.c7914864080@nixpkgs.nixlore.dev>
In-Reply-To: <605492@nixpkgs.nixlore.dev>
References: <605492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605492#issuecomment-7914864080
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 605492 --tests --additional-package pkgsCross.aarch64-multiplatform.vulkan-tools --skip-package pkgsCross.aarch64-multiplatform.vulkan-tools.tests.mock-driver`
Commit: `8a6b44aa44145d12535de2c162ba2a971558c2fa`

---
### `x86_64-linux`

  ✅ 3 tests built:

- lact.tests.lact
- vkdt.tests.version
- vulkan-tools.tests.mock-driver

  ✅ 22 packages built:

- bottles-unwrapped
- corectrl
- cubyz
- gpu-viewer
- hardinfo2
- hw-probe
- hyperspeedcube
- bottles
- irori-unwrapped
- irori
- koboldcpp-vulkan
- lact
- kdePackages.kinfocenter
- lutris
- lutris-free
- lutris-unwrapped
- mangojuice
- pkgsCross.aarch64-multiplatform.vulkan-tools
- qmplay2 (qmplay2-qt6)
- qmplay2-qt5
- vkdt
- vulkan-tools
