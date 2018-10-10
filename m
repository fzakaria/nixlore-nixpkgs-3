From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glava: 1.5.1 -> 1.5.5
Date: Wed, 10 Oct 2018 20:42:31 +0000
Message-ID: <48086.c428724184@nixpkgs.nixlore.dev>
In-Reply-To: <48086@nixpkgs.nixlore.dev>
References: <48086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48086#issuecomment-428724184
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48086&attempt_id=6957b9d3-bcf1-4265-a226-23e16692c577)

Attempted: glava

Partial log (click to expand)
```
remote: Counting objects: 100% (76/76), done.
remote: Compressing objects: 100% (69/69), done.
remote: Total 76 (delta 10), reused 34 (delta 3), pack-reused 0
From https://github.com/Dav1dde/glad
 * tag               v0.1.24    -> FETCH_HEAD
Switched to a new branch 'fetchgit'
removing `.git'...
fixed-output derivation produced path '/nix/store/5msba2vm2jqbw28vnl4zxbcnd6wp23wk-glava' with sha256 hash '10b977dap71af7jx73z15qws9ybxvrrl2s143r3hf5xpgf2s8c14' instead of the expected hash '0y5nz51r5brxs0xc100ingfrm96kl49gwnslhscvfxwwqrb6g1p1'
cannot build derivation '/nix/store/xa3dmx7ry1zjp4paqlz8ybh6v4s4ahk5-glava-1.5.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/xa3dmx7ry1zjp4paqlz8ybh6v4s4ahk5-glava-1.5.4.drv' failed
```
