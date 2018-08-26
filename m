From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pygobject3 introspection typelib not found
Date: Sun, 26 Aug 2018 20:52:36 +0000
Message-ID: <45662.c416071268@nixpkgs.nixlore.dev>
In-Reply-To: <45662@nixpkgs.nixlore.dev>
References: <45662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45662#issuecomment-416071268
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell -p 'python3.withPackages (p: [p.pygobject3])' --run python` seems to work for me (though not very obvious that's a thing). Installing python libraries directly with eg. nix-env isn't really supported: https://nixos.wiki/wiki/Python
