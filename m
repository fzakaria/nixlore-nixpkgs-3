From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] elasticsearch: use 6.x as default version, remove unsupported releases
Date: Fri, 03 Aug 2018 10:54:43 +0000
Message-ID: <44389.c410218624@nixpkgs.nixlore.dev>
In-Reply-To: <44389@nixpkgs.nixlore.dev>
References: <44389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44389#issuecomment-410218624
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44389&attempt_id=885f50e2-1369-4a96-b911-8ec391706041)

The following builds were skipped because they don't evaluate on x86_64-linux: tests.nixos.tests.elk.ELK-6

Partial log (click to expand)
```
Cannot nix-instantiate `tests.nixos.tests.elk.ELK-6' because:
error: attribute 'nixos' in selection path 'tests.nixos.tests.elk.ELK-6' not found

```
