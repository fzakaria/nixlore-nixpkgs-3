From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [wip] Statically built Nix
Date: Sun, 29 Sep 2019 10:27:24 +0000
Message-ID: <56281.c536280494@nixpkgs.nixlore.dev>
In-Reply-To: <56281@nixpkgs.nixlore.dev>
References: <56281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56281#issuecomment-536280494
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It gets all the way to nix now:

```
Updating Autotools / GNU config script to a newer upstream version: ./config/config.guess
configuring
chmod: missing operand after 'u+w'
Try 'chmod --help' for more information.
builder for '/nix/store/17hykiklqbk2dyq3jcj6pdb9b32sl9yk-nix-2.3-x86_64-unknown-linux-musl.drv' failed with exit code 1
```

EDIT: will continue after lunch, seems like boost copying needs fixes for static compilatin.
