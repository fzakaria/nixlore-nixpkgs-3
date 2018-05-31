From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfs-utils: 2.1.1 -> 2.3.2
Date: Thu, 31 May 2018 02:13:47 +0000
Message-ID: <41285.c393379320@nixpkgs.nixlore.dev>
In-Reply-To: <41285@nixpkgs.nixlore.dev>
References: <41285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41285#issuecomment-393379320
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41285&attempt_id=e5dd6225-fd89-40d6-9017-bf24063806d5)

The following builds were skipped because they don't evaluate on x86_64-linux: tests.nfs

Partial log (click to expand)
```
Cannot nix-instantiate `tests.nfs' because:
error: attribute 'nfs' in selection path 'tests.nfs' not found

```
