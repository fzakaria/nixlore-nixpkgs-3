From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: exfat is marked as broken
Date: Wed, 16 Jan 2019 21:21:49 +0000
Message-ID: <53678.c454946770@nixpkgs.nixlore.dev>
In-Reply-To: <53678@nixpkgs.nixlore.dev>
References: <53678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53678#issuecomment-454946770
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@makefu at least in stable (18.09) the build still fails: 
```
nixos-rebuild switch                                                                                                                                         /home/spiollinux
building Nix...
building the system configuration...
error: Package ‘exfat-nofuse-2018-04-16-4.19.15’ in /nix/store/ydgrdshzbj6xyr86bihhc9zyjyp964k1-nixos-18.09.1922.97e0d53d669/nixos/pkgs/os-specific/linux/exfat/default.nix:31 is marked as broken, refusing to evaluate.
```

channel is at nixos-18.09.1922.97e0d53d669
