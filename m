From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkg builds in nix-shell, but not in nix-env
Date: Mon, 09 Mar 2020 18:11:00 +0000
Message-ID: <82145.c596692405@nixpkgs.nixlore.dev>
In-Reply-To: <82145@nixpkgs.nixlore.dev>
References: <82145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82145#issuecomment-596692405
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
installing 'surge-1.6.6'
these derivations will be built:
  /nix/store/21zd9z4fiinm2s6h6z0k3a5ywpq24ziy-surge-1.6.6.drv
building '/nix/store/21zd9z4fiinm2s6h6z0k3a5ywpq24ziy-surge-1.6.6.drv'...
building
/nix/store/mlvv07nd2c7kaqd5mcqf5iv2j55mjx23-stdenv-linux/setup: line 1299: .: filename argument required
.: usage: . filename [arguments]
builder for '/nix/store/21zd9z4fiinm2s6h6z0k3a5ywpq24ziy-surge-1.6.6.drv' failed with exit code 2
error: build of '/nix/store/21zd9z4fiinm2s6h6z0k3a5ywpq24ziy-surge-1.6.6.drv' failed
```
