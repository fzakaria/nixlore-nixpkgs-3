From: "svenkeidel" <svenkeidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cataclysm-dda: 0.D -> 0.E
Date: Mon, 06 Apr 2020 14:11:11 +0000
Message-ID: <84261.c609819384@nixpkgs.nixlore.dev>
In-Reply-To: <84261@nixpkgs.nixlore.dev>
References: <84261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84261#issuecomment-609819384
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other nix packages like Emacs also allow to add plugins. In case of emacs this is possible with the `emacsWithPackages` function (https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/emacs/wrapper.nix#L9).

For cataclysm I would imagine a function `cataclysmWithMods( mods: [ mods.mod1 mods.mod2 ])`. @mnacamura, it should be easy to convert your overlay to such a function.
