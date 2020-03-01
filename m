From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/activation: propagate system to nested configurations
Date: Sun, 01 Mar 2020 03:39:17 +0000
Message-ID: <81241.c593048964@nixpkgs.nixlore.dev>
In-Reply-To: <81241@nixpkgs.nixlore.dev>
References: <81241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81241#issuecomment-593048964
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > the initial system passed to eval-config.nix, and use that for the nested calls.
> 
> That is because when `top-level.nix` is being evaluated the `system` argument stored in [config.nixpkgs.system](https://github.com/NixOS/nixpkgs/blob/806fac5d109cdc6653c33a18924dac31ac477a2b/nixos/lib/eval-config.nix#L43) could have been override by the user `configuration.nix`, right?

Yeah.
