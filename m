From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim-nox is too old
Date: Wed, 11 Nov 2015 03:10:24 +0000
Message-ID: <10618.c155648614@nixpkgs.nixlore.dev>
In-Reply-To: <10618@nixpkgs.nixlore.dev>
References: <10618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10618#issuecomment-155648614
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regular vim doesn't install gvim, however:

```
The program ‘gvim’ is currently not installed. It is provided by
several packages. You can install it by typing one of the following:
  nix-env -iA nixos.vimHugeX
  nix-env -iA nixos.vimNox
```

So maybe it doesn't stand for `no x` after all. :confused:
