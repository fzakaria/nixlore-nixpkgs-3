From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abc-verifier: 20160818 -> 2018-07-08
Date: Fri, 13 Jul 2018 03:09:17 +0000
Message-ID: <43457.c404712595@nixpkgs.nixlore.dev>
In-Reply-To: <43457@nixpkgs.nixlore.dev>
References: <43457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43457#issuecomment-404712595
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43457&attempt_id=853c875a-d5a5-44d4-b28d-8c28a20319aa)

The following builds were skipped because they don't evaluate on aarch64-linux: pkgsMusl.ab-verifier

Partial log (click to expand)
```
Cannot nix-instantiate `pkgsMusl.ab-verifier' because:
error: attribute 'ab-verifier' in selection path 'pkgsMusl.ab-verifier' not found

```
