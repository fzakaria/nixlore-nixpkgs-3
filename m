From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Technical Details section should be easier to fill out, more comprehensive, and usable in IRC
Date: Sun, 30 Jul 2017 01:47:38 +0000
Message-ID: <27758.c318871685@nixpkgs.nixlore.dev>
In-Reply-To: <27758@nixpkgs.nixlore.dev>
References: <27758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27758#issuecomment-318871685
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

other details that may be of use:
* what files nixos is loading
`nix-instantiate '<nixpkgs/nixos>' -A system`
* what is currently mounted, `mount`, vs what `/etc/nixos/hardware-configuration.nix` wants and what `blkid /dev/sd*` and `lsblk` say is available
