From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/system-environment: prepend wrapperDir to PATH
Date: Sat, 05 Oct 2019 02:48:31 +0000
Message-ID: <70430.c538609939@nixpkgs.nixlore.dev>
In-Reply-To: <70430@nixpkgs.nixlore.dev>
References: <70430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70430#issuecomment-538609939
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hedning Really good catch :+1: I actually noticed this on a couple of occasions now.

An aside, I've seen all sorts of upstream reports about environment pollution with the systemd sessions. (etc.)

* https://gitlab.gnome.org/GNOME/gnome-session/issues/35
* https://gitlab.gnome.org/GNOME/gnome-session/issues/32
* https://gitlab.gnome.org/GNOME/gnome-session/issues/28
* https://gitlab.gnome.org/GNOME/gdm/issues/505
