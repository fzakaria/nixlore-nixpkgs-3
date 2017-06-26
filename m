From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal2nix unusable from within a nix-shell
Date: Mon, 26 Jun 2017 16:20:35 +0000
Message-ID: <25717.c311109027@nixpkgs.nixlore.dev>
In-Reply-To: <25717@nixpkgs.nixlore.dev>
References: <25717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25717#issuecomment-311109027
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So following is true on my NixOS using Nix 1.11.10:

```
$ nix-shell -p bash --run "echo $NIX_REMOTE"
daemon
```
