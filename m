From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: nixos-assimilate: Turn currently running system into NixOS
Date: Wed, 08 Oct 2014 14:52:15 +0000
Message-ID: <2079.c58370058@nixpkgs.nixlore.dev>
In-Reply-To: <2079@nixpkgs.nixlore.dev>
References: <2079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2079#issuecomment-58370058
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman: I'm not using a "tree of attributes" on the Nix part, but we already discussed this on IRC and I've added a variation that's similar to systemd units, thanks for the suggestion.

So far I guess we pretty much ruled out variation 1 and 2 and it's probably going to be either 3, 4 or something in between.
