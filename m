From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative Docker containers are always wanted by multi-user.target
Date: Wed, 25 Dec 2019 02:32:53 +0000
Message-ID: <73111.c568824516@nixpkgs.nixlore.dev>
In-Reply-To: <73111@nixpkgs.nixlore.dev>
References: <73111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73111#issuecomment-568824516
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After learning about NixOS and Nix the past few months, I found out about `lib.mkForce` which, as the name implies, overwrites what's been set in the module.   
I still think it'd be nicer to have an integrated option so that you don't have to touch the systemd service manually.
