From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase: 2.1.0 -> 2.5.0
Date: Wed, 22 Aug 2018 20:11:25 +0000
Message-ID: <44698.c415163559@nixpkgs.nixlore.dev>
In-Reply-To: <44698@nixpkgs.nixlore.dev>
References: <44698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44698#issuecomment-415163559
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44698&attempt_id=a986ca3d-94da-4ff6-9d28-06330551c7b8)

Attempted: keybase

Partial log (click to expand)
```
        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
github.com/keybase/client/go/stellar/relays
github.com/keybase/client/go/saltpackkeys
github.com/keybase/client/go/git
github.com/keybase/client/go/ephemeral
github.com/keybase/client/go/stellar
github.com/keybase/client/go/stellar/stellarsvc
builder for '/nix/store/bgzv5lfykc0wrg24c8fkjrsiq6xh55kq-keybase-2.5.0.drv' failed with exit code 1
error: build of '/nix/store/bgzv5lfykc0wrg24c8fkjrsiq6xh55kq-keybase-2.5.0.drv' failed
```
