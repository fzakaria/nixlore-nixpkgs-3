From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grafx2: 2.4 -> 2.6
Date: Wed, 26 Feb 2020 05:18:14 +0000
Message-ID: <57739.c591243961@nixpkgs.nixlore.dev>
In-Reply-To: <57739@nixpkgs.nixlore.dev>
References: <57739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57739#issuecomment-591243961
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about the delay. Currently reworking this with better style. First commit (cito) is up at bb010g/nixpkgs@14eb8434e1dbe8d2f71f58003cea85f484156f79 (on the [`bb010g:grafx2-2.6-neo`](https://github.com/bb010g/nixpkgs/commits/grafx2-2.6-neo) branch), and I'll get rid of that branch once Grafx2 is actually included again.

There's a strange stripping/`dotnet`/.NET Core interaction detailed in `cito/unstable.nix` if anyone wants to figure that out.
