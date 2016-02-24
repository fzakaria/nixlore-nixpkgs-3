From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: libgcrypt11 url not working
Date: Wed, 24 Feb 2016 13:56:39 +0000
Message-ID: <13363.c188265642@nixpkgs.nixlore.dev>
In-Reply-To: <13363@nixpkgs.nixlore.dev>
References: <13363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13363#issuecomment-188265642
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, right -- `nix-build` uses only `~/.nixpkgs/config.nix`. You can place the needed code there as instructed. Another possibility if you want to rebuild the whole system using this repository (it will be latest unstable NixOS channel with Steam patches applied) is to do `nixos-rebuild switch -I nixpkgs=path/to/this/nixpkgs`
