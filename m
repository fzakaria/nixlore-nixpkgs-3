From: "gavinrogers" <gavinrogers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] holochain-go: init at 0.1.0-alpha
Date: Fri, 06 Jul 2018 12:28:22 +0000
Message-ID: <42937.c403019529@nixpkgs.nixlore.dev>
In-Reply-To: <42937@nixpkgs.nixlore.dev>
References: <42937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42937#issuecomment-403019529
X-GitHub-Login: gavinrogers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm what's the easiest way to create a job in hydra that will build this? I'm trying a jobset with the "nix expression" set to ./pkgs/servers/holochain-go/default.nix and the input value "https://github.com/gavinrogers/nixpkgs init_holochain" but that doesn't seem to work

EDIT: the error I'm getting is ```Jobset contains a job with an empty name. Make sure the jobset evaluates to an attrset of jobs.```
