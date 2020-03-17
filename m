From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [ZHF] kicad: don't build versions with 3d on Hydra
Date: Tue, 17 Mar 2020 18:30:47 +0000
Message-ID: <82760.c600230496@nixpkgs.nixlore.dev>
In-Reply-To: <82760@nixpkgs.nixlore.dev>
References: <82760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82760#issuecomment-600230496
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @veprbl unfortunately this won't fix the `kicad-unstable` failure since there is no `kicad-unstable-small`

I'm aware of this. You could add `kicad-unstable-small` if you really need it.

> (just adding that doesn't seem like a neat solution...)
> and that will result in `kicad` getting marked as broken since it's all 1 package
> unless `meta.broken = ( ! stable );` is used, but i'd rather save that as a last resort...

I don't understand why you say that `kicad-unstable` will be marked as broken.
