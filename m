From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix GHCJS 7.10
Date: Mon, 02 Apr 2018 18:19:42 +0000
Message-ID: <38314.c378000355@nixpkgs.nixlore.dev>
In-Reply-To: <38314@nixpkgs.nixlore.dev>
References: <38314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38314#issuecomment-378000355
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38314&attempt_id=68846711-1624-4e54-a852-09147d90a9ca)

The following builds were skipped because they don't evaluate on x86_64-linux: haskellPackages.ghcjs

Partial log (click to expand)
```
Cannot nix-instantiate `haskellPackages.ghcjs' because:
[31;1merror:[0m attribute 'ghcjs' in selection path 'haskellPackages.ghcjs' not found

```
