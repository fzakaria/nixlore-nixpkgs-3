From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libdbus calls the wrong dbus-launch binary (was gnome-keyring-daemon[1898]: couldn't connect to dbus session bus)
Date: Wed, 11 Feb 2015 13:44:56 +0000
Message-ID: <4414.c73882545@nixpkgs.nixlore.dev>
In-Reply-To: <4414@nixpkgs.nixlore.dev>
References: <4414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4414#issuecomment-73882545
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

X11 is used for autolaunch and it's used by dbus-launch. I wouldn't drop it :) Again, what about adding a new bundled package combining the two so that packages that require libdbus to call dbus-launch can use this package?
So dbus_libs, dbus_tools and dbus_all.
