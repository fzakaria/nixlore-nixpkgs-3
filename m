From: "sovelten" <sovelten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (nixos-install & nixos-enter) Chroot cannot resolve dns names
Date: Mon, 07 Jun 2021 20:30:22 +0000
Message-ID: <39665.c856233692@nixpkgs.nixlore.dev>
In-Reply-To: <39665@nixpkgs.nixlore.dev>
References: <39665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39665#issuecomment-856233692
X-GitHub-Login: sovelten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`$ sudo cp /etc/resolv.conf /mnt/etc/resolv.conf` solved it for me.
The file did not get replaced when running nixos-enter.
Still far from ideal though
