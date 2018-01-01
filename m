From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A function to compose overlays?
Date: Mon, 01 Jan 2018 04:18:02 +0000
Message-ID: <33258.c354635931@nixpkgs.nixlore.dev>
In-Reply-To: <33258@nixpkgs.nixlore.dev>
References: <33258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33258#issuecomment-354635931
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’m not sure if my definition is really correct

It seems to be fine.

With it, you can do even nested overlays that work as expected (and definition sites need not—and should not—know about the nesting): 

https://github.com/michalrus/dotfiles/blob/c5c352b0dccb70a0515277ab79f591080cd03e6c/nixos-config/overlays/default.nix#L25-L49.

It’s not *super* convenient, but at least it’s something. ¯\\\_(ツ)\_/¯
