From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitAndTools.pre-commit: init at 1.10.4
Date: Tue, 31 Jul 2018 12:30:23 +0000
Message-ID: <44239.c409203566@nixpkgs.nixlore.dev>
In-Reply-To: <44239@nixpkgs.nixlore.dev>
References: <44239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44239#issuecomment-409203566
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44239&attempt_id=7e6efe04-bf30-452d-9d5c-d3dae3d49d51)

The following builds were skipped because they don't evaluate on aarch64-linux: pre-commit

Partial log (click to expand)
```
Cannot nix-instantiate `pre-commit' because:
error: attribute 'pre-commit' in selection path 'pre-commit' not found

```
