From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sysdig crashes with segmentation fault
Date: Fri, 23 Nov 2018 22:38:30 +0000
Message-ID: <32485.c441325902@nixpkgs.nixlore.dev>
In-Reply-To: <32485@nixpkgs.nixlore.dev>
References: <32485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32485#issuecomment-441325902
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Funny. I just booted [this 18.03 OVA](https://hydra.nixos.org/build/84693128) thinking it was surely because 0.20.0 was not compatible with a 4.14 kernel but no. It turns out to be working fine here after adding `programs.sysdig.enable = true;` to my configuration.nix and rebuilding/rebooting.

What's your kernel version? Standard or hardened?
