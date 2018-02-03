From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Wayland Support
Date: Sat, 03 Feb 2018 17:04:16 +0000
Message-ID: <5071.c362834534@nixpkgs.nixlore.dev>
In-Reply-To: <5071@nixpkgs.nixlore.dev>
References: <5071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5071#issuecomment-362834534
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was able to run @hedning's method.  But using that method, I needed to run it inside a nix-shell with `glib.dev` installed; as it failed without the gsettings command in the PATH.

Weird, `gnome-session` should be wrapped: https://github.com/NixOS/nixpkgs/blob/cff5eec3825f6158f8296eb194c2b1d53d36cad8/pkgs/desktops/gnome-3/core/gnome-session/default.nix#L24
