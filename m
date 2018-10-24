From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia Pkgs in NixOS
Date: Wed, 24 Oct 2018 21:21:51 +0000
Message-ID: <20649.c432832796@nixpkgs.nixlore.dev>
In-Reply-To: <20649@nixpkgs.nixlore.dev>
References: <20649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20649#issuecomment-432832796
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just found this issue and it's the best source of knowledge on nixos + Julia I've found so far. @nico202 do you by chance have a working solution for Julia 1.01? This approach [for conda](http://www.jaakkoluttinen.fi/blog/conda-on-nixos/) seems relevant

Edit: as a temporary solution, I enabled docker and use https://hub.docker.com/r/jupyter/datascience-notebook/
