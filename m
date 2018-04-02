From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix GHCJS 7.10
Date: Mon, 02 Apr 2018 18:19:58 +0000
Message-ID: <38314.c378000438@nixpkgs.nixlore.dev>
In-Reply-To: <38314@nixpkgs.nixlore.dev>
References: <38314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38314#issuecomment-378000438
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38314&attempt_id=2e8c474b-05e3-4140-86d5-2b0410d193ee)

The following builds were skipped because they don't evaluate on aarch64-linux: haskellPackages.ghcjs

Partial log (click to expand)
```
Cannot nix-instantiate `haskellPackages.ghcjs' because:
[31;1merror:[0m attribute 'ghcjs' in selection path 'haskellPackages.ghcjs' not found

```
