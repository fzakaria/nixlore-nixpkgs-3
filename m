From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mousetweaks: init at 3.32.0
Date: Wed, 24 Apr 2019 20:41:29 +0000
Message-ID: <60176.c486417321@nixpkgs.nixlore.dev>
In-Reply-To: <60176@nixpkgs.nixlore.dev>
References: <60176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60176#issuecomment-486417321
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have elementary and some other VM definitions on hand, so I just run
> 
> ```shell
> nixos-rebuild build-vm -I nixpkgs=$HOME/Projects/nixpkgs -I nixos-config=../nix-playground/elementary.nix
> env QEMU_NET_OPTS="hostfwd=tcp::2222-:22" ./result/bin/run-*-vm
> ```

huh, I tend to keep a repo of configurations and just use an alias to build them when it's in the working directory.

Also looks like they even ship this tool
https://github.com/elementary/metapackages/blob/f27df798111e207f056a7a3d63eaf495aa0d34a7/desktop-recommends-amd64#L133

> Yeah, I was lazy and it was not very high in my queue since I was not sure what it actually does.

Same there, they shipped it so I almost packaged it. But didn't know what it was for.
