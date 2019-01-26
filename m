From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim-addon-nix seems to no longer work with neovim
Date: Sat, 26 Jan 2019 22:30:55 +0000
Message-ID: <54585.c457871473@nixpkgs.nixlore.dev>
In-Reply-To: <54585@nixpkgs.nixlore.dev>
References: <54585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54585#issuecomment-457871473
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The simple, stupid solution would be to just do `export HOME=$TMPDIR`. That should work. It'll generate some unnecessary files, but as long as it also generates the remote manifest that should be fine.
