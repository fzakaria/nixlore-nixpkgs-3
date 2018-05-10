From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] misc packages: Fewer cross attrs
Date: Thu, 10 May 2018 15:52:31 +0000
Message-ID: <40276.c388096540@nixpkgs.nixlore.dev>
In-Reply-To: <40276@nixpkgs.nixlore.dev>
References: <40276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40276#issuecomment-388096540
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40276&attempt_id=2118af4a-e135-41b2-8a0f-e1a1e11c5751)

Attempted: cscope, fossil

The following builds were skipped because they don't evaluate on x86_64-darwin: yacas

Partial log (click to expand)
```
to ~/.config/nixpkgs/config.nix.


these paths will be fetched (1.48 MiB download, 4.65 MiB unpacked):
  /nix/store/akaj5h1ni0arprr97vail15v4klx1d7a-fossil-2.6
  /nix/store/yyzajpm6lj8dydz37q6ccr3nmc97idhq-cscope-15.8b
copying path '/nix/store/yyzajpm6lj8dydz37q6ccr3nmc97idhq-cscope-15.8b' from 'https://cache.nixos.org'...
copying path '/nix/store/akaj5h1ni0arprr97vail15v4klx1d7a-fossil-2.6' from 'https://cache.nixos.org'...
/nix/store/yyzajpm6lj8dydz37q6ccr3nmc97idhq-cscope-15.8b
/nix/store/akaj5h1ni0arprr97vail15v4klx1d7a-fossil-2.6
```
