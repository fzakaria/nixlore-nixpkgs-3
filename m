From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] initial TBS driver
Date: Mon, 23 Apr 2018 22:15:54 +0000
Message-ID: <32049.c383740433@nixpkgs.nixlore.dev>
In-Reply-To: <32049@nixpkgs.nixlore.dev>
References: <32049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32049#issuecomment-383740433
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.32049&attempt_id=6832a1c1-dfa9-44a8-b16d-d6e308ee1eb9)

The following builds were skipped because they don't evaluate on x86_64-linux: tbs

Partial log (click to expand)
```
Cannot nix-instantiate `tbs' because:
error: attribute 'tbs' in selection path 'tbs' not found

```
