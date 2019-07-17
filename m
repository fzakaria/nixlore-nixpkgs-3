From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hplip: add missing dependency
Date: Wed, 17 Jul 2019 16:10:17 +0000
Message-ID: <58515.c512348600@nixpkgs.nixlore.dev>
In-Reply-To: <58515@nixpkgs.nixlore.dev>
References: <58515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58515#issuecomment-512348600
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hhm0 Still an issue on current 19.03:
```
[userp@nix01:~]$ hp-toolbox 

HP Linux Imaging and Printing System (ver. 3.19.1)
HP Device Manager ver. 15.0

Copyright (c) 2001-15 HP Development Company, LP
This software comes with ABSOLUTELY NO WARRANTY.
This is free software, and you are welcome to distribute it
under certain conditions. See COPYING file for more details.

error: No module named enum

[userp@nix01:~]$ nixos-version
19.03.173144.973a2705351 (Koi)

```
