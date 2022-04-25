From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild should use nix.* options when building nixpkgs
Date: Mon, 25 Apr 2022 14:21:33 +0000
Message-ID: <8160.c1108642455@nixpkgs.nixlore.dev>
In-Reply-To: <8160@nixpkgs.nixlore.dev>
References: <8160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8160#issuecomment-1108642455
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great!

Not sure what to do about problem 2) though.
Maybe define a nix wrapper script that converts all configuration options that make sense into command line options, and then nixos-rebuild first builds that wrapper and uses it to build the system, just like it first builds Nix?
