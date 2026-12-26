From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidiaPackages.legacy_580: 580.196.07 -> 580.196.11.v01
Date: Sat, 26 Dec 2026 15:51:39 +0000
Message-ID: <607425.c8097057423@nixpkgs.nixlore.dev>
In-Reply-To: <607425@nixpkgs.nixlore.dev>
References: <607425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607425#issuecomment-8097057423
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226155139.LJpooTd8mcMOtl-0CY0feCJ91Lx6nDifDxtuIt8LN0Q@z>

It turns out that NVIDIA now publishes kernel compatibility fixes as a branch outside of schedule official releases.
This fixes the open variant of the driver, the closed-source variant remains broken on linux 7.4 and is marked as such.

See https://github.com/NVIDIA/open-gpu-kernel-modules/commits/580-linux-compat/
