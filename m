From: "alkeryn" <alkeryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Access system level option from profile level overlays
Date: Wed, 28 Aug 2019 18:48:55 +0000
Message-ID: <67636.c525874433@nixpkgs.nixlore.dev>
In-Reply-To: <67636@nixpkgs.nixlore.dev>
References: <67636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67636#issuecomment-525874433
X-GitHub-Login: alkeryn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

because i want to use the same overlays for all my computers (with nix-env) but have things specific to each computers (using conditions) in the overlays and have those options defined in configuration.nix
here are my nix related dotfile for ex
https://github.com/Alkeryn/dotfiles/tree/master/.config/nixos
https://github.com/Alkeryn/dotfiles/tree/master/.config/nixpkgs
https://github.com/Alkeryn/dotfiles/tree/master/bin/shell/env
https://github.com/Alkeryn/dotfiles/tree/master/bin/wpc
