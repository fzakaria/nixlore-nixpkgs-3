From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Modemmanager systemd service missing?
Date: Mon, 23 Nov 2015 11:32:45 +0000
Message-ID: <11197.c158910345@nixpkgs.nixlore.dev>
In-Reply-To: <11197@nixpkgs.nixlore.dev>
References: <11197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11197#issuecomment-158910345
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman thank you for clarification. It looks like there are no proper dbus/udev rules to support my modem and that's why it's not activated.

btw, geoclue2 is not working but I use redshift which requires dbus for geoclue2 and is says geoclue2 is not present instead of activating it, so looks like somehing is broken here.

@gebner I was looking in manual for modem (for ModemManager) but looks like it was added in new version and that's why I couldn't find it :(, I'll add this as well, thank you for tip.
