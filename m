From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm: fix tmpfiles path
Date: Wed, 19 Sep 2018 14:04:00 +0000
Message-ID: <46886.c422816499@nixpkgs.nixlore.dev>
In-Reply-To: <46886@nixpkgs.nixlore.dev>
References: <46886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46886#issuecomment-422816499
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46886&attempt_id=499c090e-0df3-4300-bb32-387e822a1d43)

The following builds were skipped because they don't evaluate on x86_64-linux: tests.lightdm

Partial log (click to expand)
```
Cannot nix-instantiate `tests.lightdm' because:
error: attribute 'lightdm' in selection path 'tests.lightdm' not found

```
