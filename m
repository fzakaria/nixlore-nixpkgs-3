From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.wireguard: 0.0.20200121 -> 0.0.20200128
Date: Wed, 29 Jan 2020 15:10:58 +0000
Message-ID: <78726.c579799763@nixpkgs.nixlore.dev>
In-Reply-To: <78726@nixpkgs.nixlore.dev>
References: <78726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78726#issuecomment-579799763
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Uhm, it's actually a compat-update for the kernels `3.10 <= Linux <= 5.5.y`, as WireGuard has been merged into the kernel and will be released in 5.6.

Yes, but the update `0.0.20200121 -> 0.0.20200128` seems only relevant for systems running a kernel >= 5.5 to avoid conflicts with the modules shipped with the kernel, so this should not affect nixos-19.09.
