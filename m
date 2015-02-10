From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libdbus calls the wrong dbus-launch binary (was gnome-keyring-daemon[1898]: couldn't connect to dbus session bus)
Date: Tue, 10 Feb 2015 15:05:16 +0000
Message-ID: <4414.c73713834@nixpkgs.nixlore.dev>
In-Reply-To: <4414@nixpkgs.nixlore.dev>
References: <4414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4414#issuecomment-73713834
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A possible solution is to include dbus-launch also in libs. And leave dbus-tools still with only binaries.
