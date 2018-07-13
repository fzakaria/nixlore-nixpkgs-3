From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abc-verifier: 20160818 -> 2018-07-08
Date: Fri, 13 Jul 2018 03:09:08 +0000
Message-ID: <43457.c404712570@nixpkgs.nixlore.dev>
In-Reply-To: <43457@nixpkgs.nixlore.dev>
References: <43457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43457#issuecomment-404712570
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43457&attempt_id=d1cc9ebc-4348-4f2b-ab0c-bd1492e10954)

The following builds were skipped because they don't evaluate on x86_64-linux: pkgsMusl.ab-verifier

Partial log (click to expand)
```
Cannot nix-instantiate `pkgsMusl.ab-verifier' because:
error: attribute 'ab-verifier' in selection path 'pkgsMusl.ab-verifier' not found

```
