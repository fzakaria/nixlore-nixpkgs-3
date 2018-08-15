From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 20kly: init at 1.4
Date: Wed, 15 Aug 2018 10:44:45 +0000
Message-ID: <45056.c413161263@nixpkgs.nixlore.dev>
In-Reply-To: <45056@nixpkgs.nixlore.dev>
References: <45056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45056#issuecomment-413161263
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45056&attempt_id=7099ea83-dde5-4f88-99b5-ed7faa1e33bd)

The following builds were skipped because they don't evaluate on x86_64-linux: 20kly

Partial log (click to expand)
```
Cannot nix-instantiate `20kly' because:
error: attribute '20kly' in selection path '20kly' not found

```
