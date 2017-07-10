From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add release test for installing NixOS without internet connection
Date: Mon, 10 Jul 2017 14:32:11 +0000
Message-ID: <27255.c314123903@nixpkgs.nixlore.dev>
In-Reply-To: <27255@nixpkgs.nixlore.dev>
References: <27255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27255#issuecomment-314123903
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin  test explicitly add grub2 and grub2-efi to install media https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/installer.nix#L235 , should that be moved to default install media?

I think installer profile should have extra packages list, which not hit installer' systemEnvironment,  but definelly included to /nix/store on installer media.
