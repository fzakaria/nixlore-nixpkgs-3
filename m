From: "equalunique" <equalunique@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm crash on unstable
Date: Sun, 28 May 2017 23:18:15 +0000
Message-ID: <24172.c304546634@nixpkgs.nixlore.dev>
In-Reply-To: <24172@nixpkgs.nixlore.dev>
References: <24172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24172#issuecomment-304546634
X-GitHub-Login: equalunique
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I may have experienced the `nixos-rebuild switch` break that deedrah mentioned. Not on my E465, but instead on an Intel Haswell desktop configured with an AMD Radeon 7750 (no integrated graphics). I applied digs' workaround to the machine because it had been showing the same `systemd-vconsole-setup.service` failure which the E465 had. With the workaround applied, rather than seeing the systemd failure warning after `nixos-rebuild switch`, Gnome3 simply disappears instead. If GDM reappears, login attempts succeed but do not bring an Gnome3 session - just GDM again. As long as this problem persists, I will have to avoid using `nixos-rebuild rebuild`. Not sure if this is really related - just adding my 2 cents here.
