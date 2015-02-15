From: "iand675" <iand675@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: live cd chrashes when trying to install NixOS (live dvd version nixos-graphical-13.10.35450.912f584-x86_64-linux)
Date: Sun, 15 Feb 2015 22:06:26 +0000
Message-ID: <1224.c74439857@nixpkgs.nixlore.dev>
In-Reply-To: <1224@nixpkgs.nixlore.dev>
References: <1224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1224#issuecomment-74439857
X-GitHub-Login: iand675
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chiming in as well– I needed to set `modprobe.blacklist=nouveau' for a GTX 960. Subsequent attempts to use 'nouveau' or 'nvidia' graphics drivers after initial installation caused Nix to fail to boot.
