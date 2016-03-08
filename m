From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-containers: add support for creating containers by specifing nixos file
Date: Tue, 08 Mar 2016 20:37:34 +0000
Message-ID: <2385.c193957520@nixpkgs.nixlore.dev>
In-Reply-To: <2385@nixpkgs.nixlore.dev>
References: <2385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2385#issuecomment-193957520
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use `containers.mycontainer.config = ./mycontainer.nix`.

But you should take a look at `containers.<name>.path`, which is exactly what you want.
