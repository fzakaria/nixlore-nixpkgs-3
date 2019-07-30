From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yggdrasil: init at 0.3.8 and add service module
Date: Tue, 30 Jul 2019 17:58:43 +0000
Message-ID: <63863.r268521678@nixpkgs.nixlore.dev>
In-Reply-To: <63863@nixpkgs.nixlore.dev>
References: <63863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63863#pullrequestreview-268521678
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! I'm looking forward to using this to replace my current ad-hoc [package](https://github.com/arcnmx/nixexprs/blob/master/pkgs/public/yggdrasil/default.nix) and [module](https://github.com/arcnmx/nixexprs/blob/master/modules/nixos/yggdrasil.nix). Leaving a few comments aiming to avoid preStart where it's unnecessary and keep the paths used a bit less hard-coded, mostly just because I'm often interested in running multiple yggdrasil services at once.
