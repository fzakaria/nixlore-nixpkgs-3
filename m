From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/displayManager: introduce defaultSession
Date: Wed, 11 Dec 2019 11:29:22 +0000
Message-ID: <53843.c564499515@nixpkgs.nixlore.dev>
In-Reply-To: <53843@nixpkgs.nixlore.dev>
References: <53843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53843#issuecomment-564499515
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar How you describe `defaultSession` is more like https://gitlab.gnome.org/GNOME/gdm/issues/542, and I think `initial` is just a synonym for `default`.

So I see it more as
* `defaultSession`
* `session`
* `autoLogin.session`

and the latter are implemented and act the same, so I don't think it should even be a separate option.
