From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Semi-automated Emacs package updates
Date: Tue, 07 Nov 2017 18:32:22 +0000
Message-ID: <31334.c342577948@nixpkgs.nixlore.dev>
In-Reply-To: <31334@nixpkgs.nixlore.dev>
References: <31334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31334#issuecomment-342577948
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still getting the following trying to eval:

```
nixpkgs $ nix-instantiate -A emacsPackagesNg.melpaPackages
error: anonymous function at /Users/mbauer/Projects/nixpkgs/pkgs/applications/editors/emacs-modes/melpa-generated.nix:1594:34 called without required argument ‘font-lock-plus’, at /Users/mbauer/Projects/nixpkgs/lib/customisation.nix:74:12
```

Is it possible to fix easily?
