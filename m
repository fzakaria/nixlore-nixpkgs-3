From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra can't evaluate nixos:trunk-combined
Date: Tue, 16 Jul 2019 21:09:16 +0000
Message-ID: <64929.c511988264@nixpkgs.nixlore.dev>
In-Reply-To: <64929@nixpkgs.nixlore.dev>
References: <64929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64929#issuecomment-511988264
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're going to get a new machine for Hydra. 

1. The new one will run all of the things the current one, minus postgres
2. The old one will continue running postgres, so it'll be able to use up all the system's RAM for cache
3. The old one has 32G RAM
4. The new one has 64G of RAM

We should be able to better evaluate then.
