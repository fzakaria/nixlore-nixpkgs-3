From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3 improvements
Date: Fri, 22 Feb 2019 22:00:29 +0000
Message-ID: <247.c466562975@nixpkgs.nixlore.dev>
In-Reply-To: <247@nixpkgs.nixlore.dev>
References: <247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247#issuecomment-466562975
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I have not encountered these problems but feel free to open issues and we will triage it.

As for `config.firefox.enableGnomeExtensions` only enables the native host connector – you will still need to install the [browser extension](https://addons.mozilla.org/en-US/firefox/addon/gnome-shell-integration/) and enable the daemon:

https://github.com/NixOS/nixpkgs/blob/23453d2d8c7189d479e26de0cf87906cb5189870/pkgs/desktops/gnome-3/extensions/chrome-gnome-shell/default.nix#L37
