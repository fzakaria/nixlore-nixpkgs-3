From: "OliverEvans96" <OliverEvans96@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia Pkgs in NixOS
Date: Fri, 06 Jul 2018 23:10:41 +0000
Message-ID: <20649.c403167654@nixpkgs.nixlore.dev>
In-Reply-To: <20649@nixpkgs.nixlore.dev>
References: <20649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20649#issuecomment-403167654
X-GitHub-Login: OliverEvans96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm curious about how this would ideally work. When one installs a package, do they do so via Pkg3 or via nix? It sounds like the approach discussed above is to manually install and compile all dependencies via nix. Is this the approach taken with python packages? Is there perhaps a solution that better leverages the existing language-specific package manager?

In general, can anyone give a description of how language-specific package managers can be handled with a declarative os package manager? Is Julia's Pkg3 better fitted to a declarative os PM than other language-specific PMs?

I'm just learning about both Nix and Pkg3, so any recommended reading would be appreciated.

Thanks!
Oliver
