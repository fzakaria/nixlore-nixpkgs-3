From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-builder: add ctags
Date: Thu, 13 Sep 2018 09:14:35 +0000
Message-ID: <46594.c420939733@nixpkgs.nixlore.dev>
In-Reply-To: <46594@nixpkgs.nixlore.dev>
References: <46594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46594#issuecomment-420939733
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Using nix-shell/direnv for ctags doesn't make sense.

You can find errors in the output when it can't find it a soon as you open a file.

There's even an option to set the [path](https://gitlab.gnome.org/GNOME/gnome-builder/blob/master/meson_options.txt#L19). This is more of a dependency I think than something for someone's specific dev environment.
