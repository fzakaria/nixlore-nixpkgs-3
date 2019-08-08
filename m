From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rename several GNOME3 options
Date: Thu, 08 Aug 2019 01:08:20 +0000
Message-ID: <66302.c519323192@nixpkgs.nixlore.dev>
In-Reply-To: <66302@nixpkgs.nixlore.dev>
References: <66302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66302#issuecomment-519323192
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would guess we use `services.dbus.packages` in order not to link the package tree into a profile when it is not necessary.
