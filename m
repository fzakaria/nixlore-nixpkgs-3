From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gtk2 themes don't work in KDE unless gtk2 package is installed explicitly
Date: Thu, 26 Sep 2019 12:18:01 +0000
Message-ID: <69455.c535476180@nixpkgs.nixlore.dev>
In-Reply-To: <69455@nixpkgs.nixlore.dev>
References: <69455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69455#issuecomment-535476180
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmmm, what do you see if you do env | grep PIXBUF?

There is no difference. In both cases (with explicitly installed gtk2 package and without) after `nixos-rebuild switch` followed by system reboot value remains the same
```
GDK_PIXBUF_MODULE_FILE=/nix/store/bj40icb9kwcv8nhq68h2amcs9w5cwd2d-gdk-pixbuf-loaders.cache
```
