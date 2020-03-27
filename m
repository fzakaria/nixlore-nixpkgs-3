From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grub: add support for passwords
Date: Fri, 27 Mar 2020 10:19:26 +0000
Message-ID: <65231.c604922453@nixpkgs.nixlore.dev>
In-Reply-To: <65231@nixpkgs.nixlore.dev>
References: <65231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65231#issuecomment-604922453
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested every options and it's working as expected. The only issue I've found is that `nixos-rebuild build-vm-with-bootloader` fails with no meaningful if the hash or the password file is invalid.

I guess if you `nixos-rebuild switch` your system the error will be explicit but I have yet to test it.
