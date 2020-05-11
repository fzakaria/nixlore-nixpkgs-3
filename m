From: "DieGoldeneEnte" <DieGoldeneEnte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails, when xserver.videoDrivers is set to [ "amdgpu-pro" ]
Date: Mon, 11 May 2020 15:21:17 +0000
Message-ID: <78031.c626771295@nixpkgs.nixlore.dev>
In-Reply-To: <78031@nixpkgs.nixlore.dev>
References: <78031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78031#issuecomment-626771295
X-GitHub-Login: DieGoldeneEnte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't look up the versions at that point, since I find it is quite cumbersome to find the kernel being used in the distribution (maybe I just look in the wrong places?).
There is also #79562 (and #46765 with 18.03), with version 20.10, (Used in Ubuntu 18.04.4). I had a short look, but didn't get to much done yet. In that issue @killercup also started on updating it.
I use [rocm](https://github.com/nixos-rocm/nixos-rocm), which I use for at the moment to get OpenCL.
