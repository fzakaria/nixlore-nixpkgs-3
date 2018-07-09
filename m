From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: po-mode for Emacs is not installed with gettext
Date: Mon, 09 Jul 2018 15:25:49 +0000
Message-ID: <17466.c403518378@nixpkgs.nixlore.dev>
In-Reply-To: <17466@nixpkgs.nixlore.dev>
References: <17466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17466#issuecomment-403518378
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, given what I hacked out here, I think this is exaclty what’s happening (see the `src` attr):

https://github.com/michalrus/dotfiles/blob/c5c352b0dccb70a0515277ab79f591080cd03e6c/nixos-config/overlays/pkgs/gettext-emacs.nix
