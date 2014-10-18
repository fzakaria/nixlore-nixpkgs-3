From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libdbus calls the wrong dbus-launch binary (was gnome-keyring-daemon[1898]: couldn't connect to dbus session bus)
Date: Sat, 18 Oct 2014 11:21:59 +0000
Message-ID: <4414.c59608460@nixpkgs.nixlore.dev>
In-Reply-To: <4414@nixpkgs.nixlore.dev>
References: <4414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4414#issuecomment-59608460
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having this problem as well lately, I haven't done any upgrade or change to my system. NetworkManager is unable to read keys from the keyring because it cannot be started.
Debugging of this stuff will be a nightmare now.
