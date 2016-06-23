From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add a module for Emacs daemon
Date: Thu, 23 Jun 2016 12:56:46 +0000
Message-ID: <16356.c228041302@nixpkgs.nixlore.dev>
In-Reply-To: <16356@nixpkgs.nixlore.dev>
References: <16356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16356#issuecomment-228041302
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and the --login part would be optional and configurable with some boolean

I'm not against adding a boolean for that, it doesn't cost much. @michalrus Could you please send me a patch? (that way _you_ have to explain the purpose of the boolean :-)).

> wondering if the `enabled` option should be split into something like `installed` and `enabled`.

I love this solution. Thanks

Someone on IRC mentioned yesterday that systemctl support for user services was far from great and he recommended using XDG autostart instead (https://github.com/ttuegel/nixos-config/blob/master/programs/emacs.nix). Do you have an opinion about that?
