From: "santicalcagno" <santicalcagno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Thu, 14 May 2020 12:50:25 +0000
Message-ID: <63720.c628612278@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-628612278
X-GitHub-Login: santicalcagno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue (rebooting would lose my changes). What I _think_ might've fixed it is adding the /boot partition manually as it wasn't showing up in `hardware-configuration.nix`. I'm not sure though, I was experimenting until I saw that changes were applied after a reboot. Hope it helps.
