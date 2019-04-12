From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vimPlugins: add vim-sneak, unicode.vim, nvim-hs.vim, far.vim, vim-rsi
Date: Fri, 12 Apr 2019 09:16:08 +0000
Message-ID: <56503.r225975648@nixpkgs.nixlore.dev>
In-Reply-To: <56503@nixpkgs.nixlore.dev>
References: <56503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56503#pullrequestreview-225975648
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Sorry for sending you through another iteration, but `nix-review` fails:

```
nix build --no-link --keep-going --max-jobs 4 --option build-use-sandbox true -f /home/timo/.cache/nix-review/pr-56503/build.nix
builder for '/nix/store/fpl1jfng1pa0skfjpk2qpy70vwx3i1y0-vimplugin-nvim-hs-vim-2019-01-05.drv' failed with exit code 1; last 10 log lines:
  unpacking sources
  unpacking source archive /nix/store/nkfkjw60szwv9c83ci8311lz26k6ixv9-source
  source root is source
  patching sources
  configuring
  building
  installing
  Building help tags
  Error detected while processing command line:
  E154: Duplicate tag "nvim-hs" in file /nix/store/8hskf9qs40h426hbyxgvxkjrxhlk6nzi-vimplugin-nvim-hs-vim-2019-01-05/share/vim-plugins/nvim-hs-vim/doc/nvim-hs.txtFailed to build help tags!
```
