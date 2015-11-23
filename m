From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Modemmanager systemd service missing?
Date: Mon, 23 Nov 2015 09:27:24 +0000
Message-ID: <11197.c158885868@nixpkgs.nixlore.dev>
In-Reply-To: <11197@nixpkgs.nixlore.dev>
References: <11197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11197#issuecomment-158885868
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spinus the modemmanager service is activated when someones tries to use `org.freedesktop.ModemManager1` in dbus. 

geoclue2 works the same way, the service is auto activated only when `org.freedesktop.GeoClue2` is used.

See http://dbus.freedesktop.org/doc/system-activation.txt
