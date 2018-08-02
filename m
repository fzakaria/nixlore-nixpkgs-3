From: "galaxite" <galaxite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia Driver Failure on GeForce GTX 1050 Ti
Date: Thu, 02 Aug 2018 00:56:33 +0000
Message-ID: <44284.c409771065@nixpkgs.nixlore.dev>
In-Reply-To: <44284@nixpkgs.nixlore.dev>
References: <44284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44284#issuecomment-409771065
X-GitHub-Login: galaxite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eadwu I made the changes, and I was given the error: `The option hardware.nvidia defined in /etc/nixos/configuration.nix does not exist.` when executing `nixos-rebuild switch`. Is that normal? I was able to use what I assume is the new system. Is there any way I can check if the card is running? I tried typing `nvidia-smi` into the terminal, but I was told the `nvidia` command doesn't exist.
