From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libdbus calls the wrong dbus-launch binary (was gnome-keyring-daemon[1898]: couldn't connect to dbus session bus)
Date: Fri, 13 Feb 2015 10:00:32 +0000
Message-ID: <4414.c74230425@nixpkgs.nixlore.dev>
In-Reply-To: <4414@nixpkgs.nixlore.dev>
References: <4414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4414#issuecomment-74230425
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyway with your suggestion you still need to install dbus tools manually, and if you don't it won't work. Especially for non-nixos.

It's all about those applications that use certain libdbus calls which will run dbus-launch or not. I understand you don't like the idea to keep libdbus broken, but since a long time this is the only issue I've seen.
