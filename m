From: "bug-buster-yom" <bug-buster-yom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some packages do not use absolute gapplication path in desktop files
Date: Tue, 01 Jan 2019 23:43:56 +0000
Message-ID: <53111.c450765936@nixpkgs.nixlore.dev>
In-Reply-To: <53111@nixpkgs.nixlore.dev>
References: <53111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53111#issuecomment-450765936
X-GitHub-Login: bug-buster-yom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so I added `glib.dev` instead of `glib` in `configuration.nix` and then `nixos-rebuild switch`.

After that, I can see both Gnome Weather and Gnome Maps showing in the menu (with no local `.desktop` workaround).
