From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: Implement configuration of NVIDIA Optimus via PRIME
Date: Mon, 09 Jul 2018 16:48:34 +0000
Message-ID: <42846.c403544717@nixpkgs.nixlore.dev>
In-Reply-To: <42846@nixpkgs.nixlore.dev>
References: <42846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42846#issuecomment-403544717
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have updated descriptions:
- First paragraph for `hardware.nvidia.optimus_prime.enable` improved to explain the NVIDIA GPU will be always on, and that this enables usage of mux-less outputs.
- NVIDIA -> Intel in two places in `hardware.nvidia.optimus_prime.intelBusId`.
