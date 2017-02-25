From: "CapSel" <CapSel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: booting nixos 17.03 image on i686 laptop MSI wind u100 causes segmentation fault in activate
Date: Sat, 25 Feb 2017 16:30:22 +0000
Message-ID: <23177.c282494851@nixpkgs.nixlore.dev>
In-Reply-To: <23177@nixpkgs.nixlore.dev>
References: <23177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23177#issuecomment-282494851
X-GitHub-Login: CapSel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I installed 16.09 some time ago (more than 2 weeks now) and updated it to nixos-unstable. I was learning about generations (mostly generating and deleting them), some services... so I can't tell when exactly things broke with perl.
For sure last Sunday update went well (nixos-rebuild switch --upgrade). Probably last Wednesday upgrade was working also. I tried yesterday and started getting similar problems with nix-build I assume - as a part of nixos-rebuild switch --upgrade.
