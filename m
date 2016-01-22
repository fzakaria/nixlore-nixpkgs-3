From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to upgrade declarative nixos container.
Date: Fri, 22 Jan 2016 21:21:46 +0000
Message-ID: <12396.c174052578@nixpkgs.nixlore.dev>
In-Reply-To: <12396@nixpkgs.nixlore.dev>
References: <12396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12396#issuecomment-174052578
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry if i wasn't clear enough.   my root NixOS environment is 15.09.  I made a container declaratively to run gitlab.  It works great.  I want to take said container and make it follow the unstable branch instead of the stable branch.  My goal is to be able to run nixos-rebuild switch --upgrade and have it upgrade.  I also tried to run the nixos-rebuild switch from with in my container this does not work as there is not a /etc/nix/configuration.nix inside  of the container because i created it declaratively.
