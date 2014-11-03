From: "dysinger" <dysinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Forced to set networking.wireless.enable = false; in order to install Gnome but Network Manager isn't working.
Date: Mon, 03 Nov 2014 22:08:19 +0000
Message-ID: <4816.c61558555@nixpkgs.nixlore.dev>
In-Reply-To: <4816@nixpkgs.nixlore.dev>
References: <4816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4816#issuecomment-61558555
X-GitHub-Login: dysinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried restarting NetworkManager.service & checking the status (in case it's related to dbus issue recently open).  It seems to be running fine as a service.
