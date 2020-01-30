From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightdm can't start a GNOME wayland session
Date: Thu, 30 Jan 2020 14:49:34 +0000
Message-ID: <56342.c580288625@nixpkgs.nixlore.dev>
In-Reply-To: <56342@nixpkgs.nixlore.dev>
References: <56342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56342#issuecomment-580288625
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm guessing lightdm finds the xsession first (since there's a gnome.desktop in both). Should probably work to just add the wayland session dir before the xsession one. Checking now.
