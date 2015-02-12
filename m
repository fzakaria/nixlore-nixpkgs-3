From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libdbus calls the wrong dbus-launch binary (was gnome-keyring-daemon[1898]: couldn't connect to dbus session bus)
Date: Thu, 12 Feb 2015 22:25:00 +0000
Message-ID: <4414.c74166583@nixpkgs.nixlore.dev>
In-Reply-To: <4414@nixpkgs.nixlore.dev>
References: <4414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4414#issuecomment-74166583
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You may end up calling a dbus-launch linked against another libdbus that way. In other distros it's easy, only one libdbus may exist on the system.
