From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 20kly: init at 1.4
Date: Wed, 15 Aug 2018 10:44:57 +0000
Message-ID: <45056.c413161309@nixpkgs.nixlore.dev>
In-Reply-To: <45056@nixpkgs.nixlore.dev>
References: <45056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45056#issuecomment-413161309
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45056&attempt_id=72ce581e-6edd-42db-91d5-b516f718b27d)

The following builds were skipped because they don't evaluate on aarch64-linux: 20kly

Partial log (click to expand)
```
Cannot nix-instantiate `20kly' because:
error: attribute '20kly' in selection path '20kly' not found

```
