From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway: Optimal NixOS integration
Date: Sat, 15 Jun 2019 16:14:31 +0000
Message-ID: <57602.c502379300@nixpkgs.nixlore.dev>
In-Reply-To: <57602@nixpkgs.nixlore.dev>
References: <57602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57602#issuecomment-502379300
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NilsIrl good idea, I added it to the list - it's already packaged in nixpkgs ([pkgs/applications/misc/bemenu/default.nix](https://github.com/NixOS/nixpkgs/blob/83a01ab93a225a230c848f6038bc0dc6a6b8f217/pkgs/applications/misc/bemenu/default.nix))

@gnidorah seems like I forgot to reply :o

Regarding the environment setup: Yes, that would be nice. I think there is already an issue to unify this for X11 and Wayland (I'll try to look it up and reference it).

Regarding the notification: Can this be reproduced (e.g. with `notify-send` and `mako`)? I don't use notifications but I could have a look at it if it doesn't work.
