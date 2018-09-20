From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_rpi: add support for 64-bit Raspberry Pi 3
Date: Thu, 20 Sep 2018 13:37:37 +0000
Message-ID: <46653.c423186037@nixpkgs.nixlore.dev>
In-Reply-To: <46653@nixpkgs.nixlore.dev>
References: <46653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46653#issuecomment-423186037
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mogorman Add `boot.kernelPackages = pkgs.linuxPackages_rpi;` to your config and then run `nixos-rebuild -I nixpkgs=/path/to/nixpkgs switch` where `/path/to/nixpkgs` is the nixpkgs git repo with this branch checked out.
