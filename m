From: "graham-at-target" <graham-at-target@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildLayeredImage creates skewed sized layers
Date: Mon, 15 Oct 2018 15:43:34 +0000
Message-ID: <48462.c429906667@nixpkgs.nixlore.dev>
In-Reply-To: <48462@nixpkgs.nixlore.dev>
References: <48462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48462#issuecomment-429906667
X-GitHub-Login: graham-at-target
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pushing it

A little bit :)

You might want to check out https://hub.docker.com/r/lnl7/nix/ / https://github.com/lnl7/nix-docker which is for running nix inside the container.

The little bit I do know, though, is you probably need to run nix not as root so it doesn't try to use build users or features which require the ability to fiddle with the kernel.
