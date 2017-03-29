From: "fdietze" <fdietze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 Support
Date: Wed, 29 Mar 2017 11:48:25 +0000
Message-ID: <22014.c290065675@nixpkgs.nixlore.dev>
In-Reply-To: <22014@nixpkgs.nixlore.dev>
References: <22014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22014#issuecomment-290065675
X-GitHub-Login: fdietze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The aarch64 image works way better. It boots correctly without any hacks and the default binary cache works well. My problem now is that `nixos-rebuild switch` fails, because there is no space left on `/boot`. I tried resizing it using gparted, but that didn't work. Any advice on resizing the boot partition?
