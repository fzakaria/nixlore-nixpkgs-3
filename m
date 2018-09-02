From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some applications are missing icons in gnome-shell activity and dock (not reproducible in a fresh account)
Date: Sun, 02 Sep 2018 14:43:28 +0000
Message-ID: <45935.c417935656@nixpkgs.nixlore.dev>
In-Reply-To: <45935@nixpkgs.nixlore.dev>
References: <45935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45935#issuecomment-417935656
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By "reinstalling GNOME shell" I meant something like `nix-env -iA nixos.gnome3.gnome-shell`.  I remember that it was this or similar command that provoked the issue in my case. 

However, now I do not have `gnome-shell` explicitly installed anywhere, but the issue remains.  (I think i might have installed it before with `nix-env -i` trying to debug something.)
