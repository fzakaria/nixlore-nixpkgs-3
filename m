From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: Decide and document scope of configuration
Date: Wed, 02 Jan 2019 20:16:36 +0000
Message-ID: <51630.c450972570@nixpkgs.nixlore.dev>
In-Reply-To: <51630@nixpkgs.nixlore.dev>
References: <51630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51630#issuecomment-450972570
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like a pretty cool project, but where are the options coming from? Is there a manifest somewhere in that repo which is used to generate that `.../postgresql/server.nix` you mentioned? (If so, then yes that's the sort of thing I was thinking about.)

I'm okay with things like `.extraConfig` options to append arbitrary text to a config file. While it's not ideal it does at least make config files a pure function of the nixos config.
