From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Test GDM in gnome3-xorg test
Date: Thu, 30 Jan 2020 10:52:07 +0000
Message-ID: <66443.c580197282@nixpkgs.nixlore.dev>
In-Reply-To: <66443@nixpkgs.nixlore.dev>
References: <66443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66443#issuecomment-580197282
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yay, we rewrote the test and with the help of https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/set-session.py allows us to force the session to gnome-xorg.
