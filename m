From: "ttamttam" <ttamttam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Terminal broken under NixOS-17.09.2826.5141f28405e
Date: Tue, 06 Feb 2018 19:54:17 +0000
Message-ID: <34364.c363544938@nixpkgs.nixlore.dev>
In-Reply-To: <34364@nixpkgs.nixlore.dev>
References: <34364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34364#issuecomment-363544938
X-GitHub-Login: ttamttam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I installed NixOS for the first time on sunday, with the ISO pointed to by the download page of NixOS (17.09.2905.c1d9aff56e0).

I faced this problem: it makes the installation very painfull.

The solution proposed by @guillaumekoenig:
```
sudo nix-store --repair-path /nix/store/609zdpfi5kpz2c7mbjcqjmpb4sd2y3j4-ncurses-6.0-20170902
sudo nixos-rebuild switch
```
seems to work after a reboot.
