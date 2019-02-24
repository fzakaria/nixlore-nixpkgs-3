From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level: expose current overlays in pkgs
Date: Sun, 24 Feb 2019 11:14:47 +0000
Message-ID: <56237.c466764489@nixpkgs.nixlore.dev>
In-Reply-To: <56237@nixpkgs.nixlore.dev>
References: <56237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56237#issuecomment-466764489
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While technically possible, there's not much you can do with them directly since it's a list of functions. What I was referring to with inspection is for debugging in the repl or `builtins.trace`.

```
nix-repl> :p pkgs.overlays
[ «lambda @ /path/to/example-overlay.nix:1:1» ]
```
