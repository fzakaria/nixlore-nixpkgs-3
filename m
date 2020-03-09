From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_{,_latest,_testing}_hardened: enable 32-bit emulation
Date: Mon, 09 Mar 2020 10:27:25 +0000
Message-ID: <82006.c596446561@nixpkgs.nixlore.dev>
In-Reply-To: <82006@nixpkgs.nixlore.dev>
References: <82006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82006#issuecomment-596446561
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enabled: https://github.com/QubesOS/qubes-linux-kernel/blob/fe861f61c2a81242070c9045bddef00b4343775b/config-base#L646

([`config-qubes`](https://github.com/QubesOS/qubes-linux-kernel/blob/fe861f61c2a81242070c9045bddef00b4343775b/config-qubes) contains Qubes-specific settings, which do not disable `CONFIG_IA32_EMULATION`).
