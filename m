From: "xrelkd" <xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-make: 0.19.2 -> 0.19.3
Date: Tue, 28 May 2019 07:19:24 +0000
Message-ID: <62139.c496395599@nixpkgs.nixlore.dev>
In-Reply-To: <62139@nixpkgs.nixlore.dev>
References: <62139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62139#issuecomment-496395599
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mmahut  Thanks for the review!

`./cargo-make` tells us:
> 'cargo-make not invoked via cargo command.'

`cargo-make` is a subcommand for `cargo`.
Try to invoke `cargo-make` via `cargo` command.
Consider the following command:
```
[nix-shell:~/.cache/nix-review/pr-62139-4/results/cargo-make/bin]$ PATH=$HOME/.cache/nix-review/pr-62139-4/results/cargo-make/bin:$PATH cargo make --version
```
