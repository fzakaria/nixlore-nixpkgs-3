From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl88x2bu: 0-unstable-2026-12-04 -> 0-unstable-2026-12-31
Date: Fri, 01 Jan 2027 12:13:13 +0000
Message-ID: <610084.c8280729452@nixpkgs.nixlore.dev>
In-Reply-To: <610084@nixpkgs.nixlore.dev>
References: <610084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610084#issuecomment-8280729452
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if anyone uses this on arm, but just in case:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 610084`
Commit: `fdac41bbb3aef36b0c041726da4c6bc772fd6790`

---
### `aarch64-linux`

  ⏩ 8 packages marked as broken and skipped:

- linuxKernel.packages.linux_xanmod.rtl88x2bu
- linuxKernel.packages.linux_xanmod_latest.rtl88x2bu
- linuxKernel.packages.linux_xanmod_stable.rtl88x2bu
- linuxKernel.packages.linux_zen.rtl88x2bu
- linuxPackages_xanmod.rtl88x2bu
- linuxPackages_xanmod_latest.rtl88x2bu
- linuxPackages_xanmod_stable.rtl88x2bu
- linuxPackages_zen.rtl88x2bu

  ✅ 6 packages built:

- linuxKernel.packages.linux_6_1.rtl88x2bu
- linuxPackages.rtl88x2bu (linuxKernel.packages.linux_6_18.rtl88x2bu)
- linuxKernel.packages.linux_6_6.rtl88x2bu
- linuxKernel.packages.linux_7_3.rtl88x2bu
- linuxPackages_latest.rtl88x2bu (linuxKernel.packages.linux_7_4.rtl88x2bu)
- linuxKernel.packages.linux_6_12.rtl88x2bu
