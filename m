From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OSError: [Errno 30] Read-only file system: '/boot/efi/nixos/vgbwi0dnqv79j3k051myc6vbyqkjwns6-linux-4.9.37-bzImage.efi'
Date: Fri, 09 Mar 2018 14:40:56 +0000
Message-ID: <28817.c371830678@nixpkgs.nixlore.dev>
In-Reply-To: <28817@nixpkgs.nixlore.dev>
References: <28817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28817#issuecomment-371830678
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, that did it for me as well, but your fsck command should be `sudo fsck -a /dev/nvme0n1p1`
