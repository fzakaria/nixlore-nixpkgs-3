From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Deprecate platform aliases
Date: Fri, 31 Aug 2018 18:01:04 +0000
Message-ID: <45717.c417744862@nixpkgs.nixlore.dev>
In-Reply-To: <45717@nixpkgs.nixlore.dev>
References: <45717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45717#issuecomment-417744862
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45717&attempt_id=e5630c96-95a3-4cc0-8afd-cb3387600b0c)

The following builds were skipped because they don't evaluate on x86_64-linux: stdenv

Partial log (click to expand)
```
Cannot nix-instantiate `stdenv' because:
GC Warning: Failed to expand heap by 10737418240 bytes
Can't start up: not enough memory

```
