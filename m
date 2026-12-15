From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vulkan-volk: hardcode libvulkan path
Date: Tue, 15 Dec 2026 00:57:43 +0000
Message-ID: <599872.c7719331572@nixpkgs.nixlore.dev>
In-Reply-To: <599872@nixpkgs.nixlore.dev>
References: <599872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599872#issuecomment-7719331572
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 599872 --tests`
Commit: `1aed5320765188b9907bd1effc8664bbf09d76e3`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- dorion
- irori-unwrapped
- irori

  ✅ 3 tests built:

- vkdt.tests.version
- vulkan-volk.tests.initialize
- lact.tests.lact

  ✅ 21 packages built:

- cubyz
- hw-probe
- hyperspeedcube
- gpu-viewer
- corectrl
- bb-launcher
- lact
- hardinfo2
- koboldcpp-vulkan
- kdePackages.kinfocenter
- bottles-unwrapped
- qmplay2 (qmplay2-qt6)
- qmplay2-qt5
- vkdt
- vulkan-tools
- vulkan-volk
- mangojuice
- lutris-unwrapped
- bottles
- lutris-free
- lutris

---

irori-unwrapped
<pre>   Compiling sharded-slab v0.1.7
   Compiling matchers v0.2.0
   Compiling tracing-log v0.2.0
   Compiling task-local v0.1.1
   Compiling qrcode v0.14.1
   Compiling pastey v0.2.3
   Compiling nu-ansi-term v0.50.3
   Compiling tracing-subscriber v0.3.23
   Compiling irori-itch v1.6.5 (/build/source/crates/store-itch)
   Compiling ksni v0.3.7
   Compiling irori-amazon v1.6.5 (/build/source/crates/store-amazon)
   Compiling irori-psn v1.6.5 (/build/source/crates/store-psn)
   Compiling gpui-kit v0.8.0
   Compiling mimalloc v0.1.52
   Compiling irori-zoom v1.6.5 (/build/source/crates/store-zoom)
   Compiling irori-session v1.6.5 (/build/source/crates/session)
   Compiling webkit2gtk v2.0.1
   Compiling tao v0.34.8
Read from remote host eu.nixbuild.net: Connection reset by peer
client_loop: send disconnect: Broken pipe</pre>
