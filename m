From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libdbus calls the wrong dbus-launch binary (was gnome-keyring-daemon[1898]: couldn't connect to dbus session bus)
Date: Tue, 10 Feb 2015 18:23:29 +0000
Message-ID: <4414.c73753435@nixpkgs.nixlore.dev>
In-Reply-To: <4414@nixpkgs.nixlore.dev>
References: <4414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4414#issuecomment-73753435
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm also thinking whether it's correct that libdbus is calling dbus-launch in this context.

Yes, that surprised me, as I thought dbus-launch is just some thin command-line wrapper around libdbus.
