From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AWS CLI version 2
Date: Mon, 01 Jun 2020 20:04:28 +0000
Message-ID: <80956.c637073754@nixpkgs.nixlore.dev>
In-Reply-To: <80956@nixpkgs.nixlore.dev>
References: <80956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80956#issuecomment-637073754
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey, I'm pretty new to nix here. Does anyone have any suggestions on how to use @dhess 's code with home-manager until the official package gets updated?

This can be done using an overlay:
https://nixos.wiki/wiki/Overlays

I would just create something like a `awscli.nix` in or local overlay directory and follow the example in wiki article, but substituting the code from above.

Another option would be to just open a PR where you do the changes and merge it into master (although this won't be an immediate change)
