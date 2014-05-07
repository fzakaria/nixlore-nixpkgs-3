From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Referencing a package from config.nix seems to imply a different stdenv
Date: Wed, 07 May 2014 09:42:05 +0000
Message-ID: <2530.c42407697@nixpkgs.nixlore.dev>
In-Reply-To: <2530@nixpkgs.nixlore.dev>
References: <2530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2530#issuecomment-42407697
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it make any difference if you set

```
export NIX_PATH=/nix/var/nix/profiles/per-user/johnw/channels/nixpkgs:nixpkgs=/Users/johnw/src/nixpkgs
```

before running `nix-env`?
