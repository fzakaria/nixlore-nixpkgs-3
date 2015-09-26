From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot connect with updated wpa_supplicant
Date: Sat, 26 Sep 2015 12:27:24 +0000
Message-ID: <8332.c143431971@nixpkgs.nixlore.dev>
In-Reply-To: <8332@nixpkgs.nixlore.dev>
References: <8332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8332#issuecomment-143431971
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

even though i tried to connect to eduroam for the past few days, the last time eduroam shows up in journalctl is back in june: http://pastebin.com/gDPzefzv
i installed gnome and used its nm-applet, so there is no typo preventing me from connecting to it.
any hints for me?

Edit: never mind, my logs were just corrupted. after deleting all logfiles i got new data.
this is my log for wpa_supplicant and networkmanager for my last boot: http://pastebin.com/yp8mXubq
