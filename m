From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix dockertools.pullImage on darwin
Date: Wed, 11 Jul 2018 18:53:59 +0000
Message-ID: <41908.c404274243@nixpkgs.nixlore.dev>
In-Reply-To: <41908@nixpkgs.nixlore.dev>
References: <41908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41908#issuecomment-404274243
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41908&attempt_id=4e25a152-90f7-4cc8-8c53-c0a340733d3d)

The following builds were skipped because they don't evaluate on x86_64-linux: spokeo

Partial log (click to expand)
```
Cannot nix-instantiate `spokeo' because:
error: attribute 'spokeo' in selection path 'spokeo' not found

```
