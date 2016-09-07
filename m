From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bundlerEnv should have defaults for gemfile, lockfile and gemset
Date: Wed, 07 Sep 2016 03:20:58 +0000
Message-ID: <18384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18384
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When using the `bundlerEnv`, everybody has to set the same variables:

``` nix
inherit ruby;
gemfile  = ./Gemfile;
lockfile = ./Gemfile.lock;
gemset   = ./gemset.nix;
```

Can't we set defaults here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/ruby-modules/bundler-env/default.nix#L9

cc: @cstrahan 
## Technical details
- NixOS: 16.09.git.0b1fad6M (Flounder)
- Nix: nix-env (Nix) 1.11.3
- nixpkgs: 16.09pre89269.8512747

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18384
