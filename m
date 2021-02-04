From: "pascalziegler" <pascalziegler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SANE module should allow editing backend configs
Date: Thu, 04 Feb 2021 18:24:32 +0000
Message-ID: <17411.c773512899@nixpkgs.nixlore.dev>
In-Reply-To: <17411@nixpkgs.nixlore.dev>
References: <17411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17411#issuecomment-773512899
X-GitHub-Login: pascalziegler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Arch I never tested the sane-airscan backend. But it worked with the samsung-unified-driver and with the static IP-Adress added to `/etc/sane.d/xerox_mfp.conf`. After reading the [NixosWiki article](https://github.com/nixos-users/wiki/wiki/Scanners) I saw that my scanner should also support sane-airscan. So I tried that with the same settings you have. With that the scanner was found, but I get an I/O Error every time I try to scan.
