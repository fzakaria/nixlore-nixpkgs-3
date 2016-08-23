From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: install-grub.pl fails during "nixos-rebuild boot" on 16.03
Date: Tue, 23 Aug 2016 11:20:01 +0000
Message-ID: <14831.c241700941@nixpkgs.nixlore.dev>
In-Reply-To: <14831@nixpkgs.nixlore.dev>
References: <14831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14831#issuecomment-241700941
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Lassulus hit the same issue. We should specify `blkid` and `btrfs` as full paths in the `install-grub.pl`.
