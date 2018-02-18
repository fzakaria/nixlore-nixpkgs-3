From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Using python library with dependencies from another application
Date: Sun, 18 Feb 2018 21:53:01 +0000
Message-ID: <35149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35149
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I want to use a `neovim` [plugin](https://github.com/raghur/vim-ghost), written in Python. The plugin has a dependency on https://github.com/dpallot/simple-websocket-server.
How can I make the dependency available at runtime to the plugin?

Simply installing the dependency using `pip` failed with an error about `setuptools`.

The only solution I can think of is starting `neovim` from a `nix-shell`. Is there a more elegant way to do this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35149
