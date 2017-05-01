From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beamPackages.hackney doesn't build
Date: Mon, 01 May 2017 15:21:14 +0000
Message-ID: <25363.c298353201@nixpkgs.nixlore.dev>
In-Reply-To: <25363@nixpkgs.nixlore.dev>
References: <25363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25363#issuecomment-298353201
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think adding [`recurseIntoAttrs`](https://github.com/NixOS/nixpkgs/blob/a53fb88d33917e052e7239392be67f10821713e2/pkgs/top-level/all-packages.nix#L55-L57) for `beamPackages` will make Hydra evaluate the set.
