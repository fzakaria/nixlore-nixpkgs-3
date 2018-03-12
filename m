From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim plugin "LanguageClient-neovim" seems to miss dependencies
Date: Mon, 12 Mar 2018 12:49:09 +0000
Message-ID: <33391.c372298166@nixpkgs.nixlore.dev>
In-Reply-To: <33391@nixpkgs.nixlore.dev>
References: <33391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33391#issuecomment-372298166
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cargo-culted with `nix repl` and loading the `default.nix` from `master` and then `:b builtins.head (import ./pkgs/vim.nix { pkgs = pkgs; lib = pkgs.lib; })`.

This results in a vim which does not print the error messages from this issue anymore. Will now do more tests.
