From: "rgoulter" <rgoulter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AWS CLI version 2
Date: Tue, 02 Jun 2020 12:48:46 +0000
Message-ID: <80956.c637520013@nixpkgs.nixlore.dev>
In-Reply-To: <80956@nixpkgs.nixlore.dev>
References: <80956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80956#issuecomment-637520013
X-GitHub-Login: rgoulter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inlining @dhess's code into the snippet from the wiki link above, I got https://gist.github.com/rgoulter/075268b116294b773a17aa4efe51e6c7

Putting the contents from this gist in `~/.config/nixpkgs/overlays/awscli.nix` would let you run `nix-env --install --attr nixpkgs.aws_cli_2_0`. (Or presumably with home manager add `pkgs.aws_cli_2_0` to the `home.packages`).
