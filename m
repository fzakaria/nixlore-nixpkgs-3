From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `libev` and `python2.7-gevent` broken on darwin
Date: Sat, 01 Aug 2015 01:19:34 +0000
Message-ID: <7275.c126845181@nixpkgs.nixlore.dev>
In-Reply-To: <7275@nixpkgs.nixlore.dev>
References: <7275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7275#issuecomment-126845181
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this related to this?

```
error: Package ‘python2.7-gevent-1.0.2’ in ‘/Users/andy/dev/nixpkgs/pkgs/top-level/python-packages.nix:6052’ is not supported on ‘x86_64-darwin’, refusing to evaluate.
For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.
For `nix-env` you can add
  { allowBroken = true; }
to ~/.nixpkgs/config.nix.

(use ‘--show-trace’ to show detailed location information)
```

Due to this problem I cannot install vim.
