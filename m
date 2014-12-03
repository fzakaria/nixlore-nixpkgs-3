From: "purefn" <purefn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: live cd chrashes when trying to install NixOS (live dvd version nixos-graphical-13.10.35450.912f584-x86_64-linux)
Date: Wed, 03 Dec 2014 18:03:22 +0000
Message-ID: <1224.c65456950@nixpkgs.nixlore.dev>
In-Reply-To: <1224@nixpkgs.nixlore.dev>
References: <1224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1224#issuecomment-65456950
X-GitHub-Login: purefn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to chime in.  I have been attempting to install NixOS on my laptop, which has a Quadro K2000M. Neither of the graphical or the minimal install images booted properly out of the box. Once I added "modprobe.blacklist=nouveau" as a boot option, I was able to get the minimum installer to boot.
