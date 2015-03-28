From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcjs: support for HaskellNG
Date: Sat, 28 Mar 2015 10:24:31 +0000
Message-ID: <6786.c87201949@nixpkgs.nixlore.dev>
In-Reply-To: <6786@nixpkgs.nixlore.dev>
References: <6786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6786#issuecomment-87201949
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more evaluation error:

```
$ nix-env -qaP
error: anonymous function at "/home/simons/.nix-defexpr/pkgs/development/libraries/haskell/ghcjs-dom/default.nix":3:1 called without required argument ‘ghcjsBase’, at "/home/simons/.nix-defexpr/lib/customisation.nix":58:12
```

56c9bbdf65d77424d24f8392fcd2b2ebe2ae9e53 fixes that.
