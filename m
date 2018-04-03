From: "andrewchambers" <andrewchambers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild does not have documented verbosity options.
Date: Tue, 03 Apr 2018 03:01:16 +0000
Message-ID: <38355.c378113285@nixpkgs.nixlore.dev>
In-Reply-To: <38355@nixpkgs.nixlore.dev>
References: <38355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38355#issuecomment-378113285
X-GitHub-Login: andrewchambers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, in that case the documentation does not make sense:

```
0

    “Errors only”: only print messages explaining why the Nix invocation failed.
1

    “Informational”: print useful messages about what Nix is doing. This is the default.
```

If 1 is the default then it is impossible to get -v 0 ?
