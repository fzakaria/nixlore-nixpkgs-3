From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Move wayland compositors in a separate module
Date: Sun, 30 Aug 2020 11:47:51 +0000
Message-ID: <53394.c683410794@nixpkgs.nixlore.dev>
In-Reply-To: <53394@nixpkgs.nixlore.dev>
References: <53394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53394#issuecomment-683410794
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to run gdm and Gnome without X on the system at all? I mean, does setting `services.xserver.displayManager.gdm.enable = true` runs gdm in Xorg?
