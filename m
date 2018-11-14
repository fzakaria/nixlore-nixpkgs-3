From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unfree software is unintuitively hidden for new users
Date: Wed, 14 Nov 2018 23:20:38 +0000
Message-ID: <17126.c438856077@nixpkgs.nixlore.dev>
In-Reply-To: <17126@nixpkgs.nixlore.dev>
References: <17126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17126#issuecomment-438856077
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just got confused by this. Already have `nixpkgs.config.allowUnfree = true;` in `configuration.nix` and in (rycee) `home.nix` but also need it in `config.nix`. Perhaps we only need one opt-in in `configuration.nix`?
