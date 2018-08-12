From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] efibootmgr: 16 -> 17
Date: Sun, 12 Aug 2018 08:12:49 +0000
Message-ID: <44927.c412326479@nixpkgs.nixlore.dev>
In-Reply-To: <44927@nixpkgs.nixlore.dev>
References: <44927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44927#issuecomment-412326479
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested in a UEFI virtual machine with a grub2 installation, since I believe that's the only installation that uses efibootmgr (which is not covered by our tests, as far as I can see.)

It correctly installs a boot entry `NixOS-boot` which boots correctly.
