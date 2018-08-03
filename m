From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] elasticsearch: use 6.x as default version, remove unsupported releases
Date: Fri, 03 Aug 2018 10:54:37 +0000
Message-ID: <44389.c410218600@nixpkgs.nixlore.dev>
In-Reply-To: <44389@nixpkgs.nixlore.dev>
References: <44389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44389#issuecomment-410218600
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44389&attempt_id=e3f9a44e-02a1-4026-a8c5-482361a66944)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.nixos.tests.elk.ELK-6

Partial log (click to expand)
```
Cannot nix-instantiate `tests.nixos.tests.elk.ELK-6' because:
error: attribute 'nixos' in selection path 'tests.nixos.tests.elk.ELK-6' not found

```
