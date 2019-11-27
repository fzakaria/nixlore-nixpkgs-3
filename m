From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No colour in alacritty when installed via `configuration.nix`
Date: Wed, 27 Nov 2019 14:52:41 +0000
Message-ID: <71300.c559119765@nixpkgs.nixlore.dev>
In-Reply-To: <71300@nixpkgs.nixlore.dev>
References: <71300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71300#issuecomment-559119765
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to [`:help term.txt`](https://github.com/neovim/neovim/blob/master/runtime/doc/term.txt), `nvim` uses the [`unibilium`](https://github.com/mauke/unibilium) library to parse terminfo.
