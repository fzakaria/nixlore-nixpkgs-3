From: "waiting-for-dev" <waiting-for-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rails: init at 6.0.1
Date: Fri, 06 Dec 2019 22:00:40 +0000
Message-ID: <74925.c562752676@nixpkgs.nixlore.dev>
In-Reply-To: <74925@nixpkgs.nixlore.dev>
References: <74925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74925#issuecomment-562752676
X-GitHub-Login: waiting-for-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm... I'm a bit confused, honestly. In the first place, why are there two different ways of packaging ruby packages? There are ruby applications much less used that rails, for example [taskjuggler](https://github.com/NixOS/nixpkgs/blob/62cb4f72282b228a9072452448b0574170bebc06/pkgs/applications/misc/taskjuggler/default.nix), which are packaged under the top namespace. On the other side, rails is under `rubyPackages_x_x` namespace. On top of that, reading at the docs it seems that [bundix is the current recommended way](https://nixos.org/nixpkgs/manual/#sec-language-ruby). Does it make sense adding this package through bundix and depreciating the one in `rubyPackages_x_x`?
