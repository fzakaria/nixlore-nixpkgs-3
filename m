From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/file-roller: init
Date: Sat, 19 Jan 2019 00:52:50 +0000
Message-ID: <54284.c455732673@nixpkgs.nixlore.dev>
In-Reply-To: <54284@nixpkgs.nixlore.dev>
References: <54284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54284#issuecomment-455732673
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am slightly confused by the fact that some D-Bus services seem to work even when only in environment.systemPackages (e.g. dconf). Anyone knows why?

Right, I wondered the same thing when I noticed that gnome didn't put it into `dbus.packages`. Might be that dconf is able to activate it's own service, and is launched through PATH at some point?
