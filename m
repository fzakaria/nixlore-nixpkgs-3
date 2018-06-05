From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixops: make overrides build instead of failing with 'nixops-_version_-py2-none-any.whl is not a valid wheel filename'
Date: Tue, 05 Jun 2018 02:21:59 +0000
Message-ID: <41472.c394559569@nixpkgs.nixlore.dev>
In-Reply-To: <41472@nixpkgs.nixlore.dev>
References: <41472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41472#issuecomment-394559569
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41472&attempt_id=4e09a721-fec7-4567-8908-47681d741602)

Attempted: nixops

Partial log (click to expand)
```
checking for references to /build in /nix/store/dwpm0vgamjxvfidw41jhvii3r3mnx2p1-nixops-1.6...
wrapping `/nix/store/dwpm0vgamjxvfidw41jhvii3r3mnx2p1-nixops-1.6/bin/.nixops-wrapped'...
running install tests
running test
.....................................
----------------------------------------------------------------------
Ran 37 tests in 0.043s

OK
/nix/store/dwpm0vgamjxvfidw41jhvii3r3mnx2p1-nixops-1.6
```
