From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] misc packages: Fewer cross attrs
Date: Thu, 10 May 2018 06:53:23 +0000
Message-ID: <40276.c387968953@nixpkgs.nixlore.dev>
In-Reply-To: <40276@nixpkgs.nixlore.dev>
References: <40276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40276#issuecomment-387968953
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40276&attempt_id=c8893c7f-6397-4378-af7a-b6c8a12ae3aa)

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
