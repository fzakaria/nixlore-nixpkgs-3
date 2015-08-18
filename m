From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: suspend does not trigger, despite desktopManagerHandlesLidAndPower = false
Date: Tue, 18 Aug 2015 16:48:46 +0000
Message-ID: <9313.c132272537@nixpkgs.nixlore.dev>
In-Reply-To: <9313@nixpkgs.nixlore.dev>
References: <9313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9313#issuecomment-132272537
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added that to my config, rebuilt and restarted systemd-logind. The issue still persists - sometimes suspend triggers, sometimes not.

Also note that I am never using an actual docking station and/or external monitors - however sometimes a usb keyboard and/or mouse
