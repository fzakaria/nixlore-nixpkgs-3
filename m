From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autofs documentation incorrect
Date: Wed, 26 Jul 2017 12:22:49 +0000
Message-ID: <27202.c318037155@nixpkgs.nixlore.dev>
In-Reply-To: <27202@nixpkgs.nixlore.dev>
References: <27202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27202#issuecomment-318037155
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used autofs without any problems for a long time (I've switched to systemd automounts recently but only because I've accidentially lost my autofs configuration). It doesn't seem to have a big maintenance burden so I'd vote for leaving it be for now.

@Mic92, @edolstra you seem to look in the old (unmaintained) repository. See https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/autofs.nix
