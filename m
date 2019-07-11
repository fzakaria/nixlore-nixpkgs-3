From: "cw789" <cw789@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gocryptfs: 1.6.1 -> 1.7
Date: Thu, 11 Jul 2019 13:36:07 +0000
Message-ID: <64614.c510488178@nixpkgs.nixlore.dev>
In-Reply-To: <64614@nixpkgs.nixlore.dev>
References: <64614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64614#issuecomment-510488178
X-GitHub-Login: cw789
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> 
> I'm generating a different `deps.nix` locally.
> 
> The process I've done to do this was
> 
>     1. checkout `gocryptfs` repo locally
> 
>     2. `$ git checkout v1.7`
> 
>     3. `$ dep2nix`
> 
> 
> Here's a gist of the [diff](https://gist.github.com/worldofpeace/99ef1009a3bb48ef8c185bbfa6f870e0)
> 
> Additionally the build fails on `darwin`.
> This patch upstream should fix this [rfjakob/gocryptfs@b1468a7](https://github.com/rfjakob/gocryptfs/commit/b1468a732fa26550f2a6f8a21cc7bd47b65a8c96) (please use `fetchpatch` in `patches`)

Thx.

About the `deps.nix` I did it on the latest commit (forgot checking out v1.7).

And I'm not sure if the thing with the `patches` I did now is right?
