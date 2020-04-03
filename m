From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: Salus
Date: Fri, 03 Apr 2020 23:19:44 +0000
Message-ID: <84132.c608799303@nixpkgs.nixlore.dev>
In-Reply-To: <84132@nixpkgs.nixlore.dev>
References: <84132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84132#issuecomment-608799303
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, so you effectively want to get rid of the Dockerfile and want to replace it with a derivation that you can pull into your container. That seems reasonable, especially as some of the dependencies like gosec are already in nixpkgs.

Precisely! Our CI is a docker container that's nixos/nix based.

> So the job is mainly getting the dependencies right and packaging the ruby-scripts.
Would you be willing to actively maintain this?
For such big projects the problem is usually not creating a package, but keeping it maintained.

I can keep it maintained yes. I don't have enough cycles to create the initial packaging. Would you be able to help on that @wamserma?
