From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When /boot is full, system rebuilds fail
Date: Wed, 05 Aug 2020 13:28:46 +0000
Message-ID: <23926.c669193683@nixpkgs.nixlore.dev>
In-Reply-To: <23926@nixpkgs.nixlore.dev>
References: <23926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23926#issuecomment-669193683
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The EFI files shouldn't take much space, you would rather be looking for old kernel images and initrds.
> 
> You can check `ls -l /nix/var/nix/profiles/system-*/kernel` for the hashes of files only in generations that have been deleted.

Thanks a lot! They are `...-bzImage.efi` and `...-initrd.efi`.
