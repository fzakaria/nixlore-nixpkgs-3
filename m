From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evolution can't load settings/accounts
Date: Mon, 27 Mar 2017 10:53:23 +0000
Message-ID: <24333.c289419718@nixpkgs.nixlore.dev>
In-Reply-To: <24333@nixpkgs.nixlore.dev>
References: <24333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24333#issuecomment-289419718
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have `dconf` installed to my `systemPackages` and it seems to work. Can you show contents of your `/etc/dbus-1/session.conf`? Do you have `/run/current-system/sw/share/dbus-1/services/ca.desrt.dconf.service` when it's in `systemPackages`?

For installing it as user installing `dconf` into environment should suffice.
