From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DBus and Xfce
Date: Wed, 01 Feb 2017 11:53:24 +0000
Message-ID: <22302.c276639258@nixpkgs.nixlore.dev>
In-Reply-To: <22302@nixpkgs.nixlore.dev>
References: <22302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22302#issuecomment-276639258
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some more digging it seems that when configuration is stored in `/etc/dbus-1` dbus needs just `--system` or `--session` argument to work. See https://github.com/abbradar/nixpkgs/commit/687579757d163eed098853e1b20f2663d6e65491 -- with this my desktop runs correctly.
