From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adding new package: pyre-check (untested)
Date: Sun, 20 May 2018 16:00:28 +0000
Message-ID: <40809.c390492389@nixpkgs.nixlore.dev>
In-Reply-To: <40809@nixpkgs.nixlore.dev>
References: <40809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40809#issuecomment-390492389
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40809&attempt_id=c31f3759-3669-40c8-9530-3559f55839f8)

The following builds were skipped because they don't evaluate on aarch64-linux: pyre-check

Partial log (click to expand)
```
Cannot nix-instantiate `pyre-check' because:
[31;1merror:[0m attribute 'pyre-check' in selection path 'pyre-check' not found

```
