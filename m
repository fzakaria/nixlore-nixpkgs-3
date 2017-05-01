From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beamPackages.hackney doesn't build
Date: Mon, 01 May 2017 14:50:08 +0000
Message-ID: <25363.c298347065@nixpkgs.nixlore.dev>
In-Reply-To: <25363@nixpkgs.nixlore.dev>
References: <25363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25363#issuecomment-298347065
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, deps built with `buildMix` seem to include the metadata whereas those built with `buildRebar3` do not. I'm not terribly familiar with either myself, so I don't know if rebar3 can produce the same metadata that Mix does or not.

How do I add smoke tests to Hydra to catch failing builds like this? Is that advisable?

Thanks for having a look.
