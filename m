From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/binfmt: add relocatable executable support
Date: Sat, 14 Nov 2026 16:37:05 +0000
Message-ID: <587965.rc4574682728@nixpkgs.nixlore.dev>
In-Reply-To: <587965.rc4574625633@nixpkgs.nixlore.dev>
References: <587965@nixpkgs.nixlore.dev> <587965.rc4574625633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587965#discussion_r4574682728
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261114163705.MG7INjEgJclfvkvkrWPa81Yu-1n-8BiFG4nB9T7Izh8@z>

> diff --git a/pkgs/os-specific/linux/binfmt-origin/default.nix b/pkgs/os-specific/linux/binfmt-origin/default.nix

My plan has always been: Introduce it into NixOS (via Nixpkgs). Get broader adoption + better motivational support and bring that to other distros.
(Long pole would be bring that broader support back to VFS maintainer and maybe add native-support without binfmt)

My recommendation: keep this here and we can pull it out later; this is not a binding part of the design where the code lives.
