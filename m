From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: fix steam-run expression
Date: Sat, 30 Jan 2021 12:41:54 +0000
Message-ID: <64315.c770206741@nixpkgs.nixlore.dev>
In-Reply-To: <64315@nixpkgs.nixlore.dev>
References: <64315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64315#issuecomment-770206741
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into this issue.

```
error: anonymous function at /nix/store/5ffnpfgddmlp1migc40b32hrk5pg4gif-nixos-20.09.2660.da3378c4aaf/nixos/pkgs/games/steam/fhsenv.nix:1:1 called with unexpected argument 'newStdcpp', at /nix/store/5ffnpfgddmlp1migc40b32hrk5pg4gif-nixos-20.09.2660.da3378c4aaf/nixos/lib/customisation.nix:69:16
(use '--show-trace' to show detailed location information)
```

Please rebase and merge.
