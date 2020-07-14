From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim-addon-nix seems to no longer work with neovim
Date: Tue, 14 Jul 2020 18:11:57 +0000
Message-ID: <54585.c658332116@nixpkgs.nixlore.dev>
In-Reply-To: <54585@nixpkgs.nixlore.dev>
References: <54585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54585#issuecomment-658332116
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh I see I interpreted [this code](https://github.com/timokau/nixpkgs/blob/2bc0e00372b60eeb80797f193f6a963ce10a0516/pkgs/applications/editors/neovim/wrapper.nix#L95) and the added comment

```
# Launch neovim with a vimrc file containing only the generated plugin
# code.
```

to mean that my own `customRC` (containing `:packadd nvim-lsp`) wouldn't be active here
