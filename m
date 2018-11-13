From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: AutoSpotting
Date: Tue, 13 Nov 2018 14:35:50 +0000
Message-ID: <50304.c438287616@nixpkgs.nixlore.dev>
In-Reply-To: <50304@nixpkgs.nixlore.dev>
References: <50304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50304#issuecomment-438287616
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have created the package but I would appreciate if you checked that it worked properly since I do not have much experience with AWS tooling. Also does the package require any propagated build inputs ?

Also if interested here are the steps that I did.

git checkout rep. nix-shell -p dep2nix. `dep2nix` will create a `deps.nix` file that you can use for all the dependencies. Then copying one of the `buildGoPackage` files and changing all the fields. I am sure there is a more automated way.
