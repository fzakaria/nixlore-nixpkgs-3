From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia_x11: 390.87 -> 410.66
Date: Thu, 18 Oct 2018 23:34:13 +0000
Message-ID: <48661.c431198065@nixpkgs.nixlore.dev>
In-Reply-To: <48661@nixpkgs.nixlore.dev>
References: <48661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48661#issuecomment-431198065
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never really did this in my PR since I assumed most people who would use it probably lie on amd64, though the assignment in `videoDrivers` should probably be checked (at least for nvidia) and defaulted to 3xx for 32bit.

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/hardware/video/nvidia.nix#L14
