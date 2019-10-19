From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awesome: Make sure it compiles with luajit
Date: Sat, 19 Oct 2019 10:01:41 +0000
Message-ID: <71292.c544122986@nixpkgs.nixlore.dev>
In-Reply-To: <71292@nixpkgs.nixlore.dev>
References: <71292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71292#issuecomment-544122986
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rasendubi what do you think about the suggestion to have a wrapped and unwrapped version of `awesome` and that the wrapped version will enable specifying lua packages to include in the search path? Just like with Neovim, wrapped and unwrapped:

https://github.com/NixOS/nixpkgs/blob/7885eeaffdbd02ff6ce5483239fba1a063b314a9/pkgs/applications/editors/neovim/default.nix#L1-L26

https://github.com/NixOS/nixpkgs/blob/7885eeaffdbd02ff6ce5483239fba1a063b314a9/pkgs/applications/editors/neovim/wrapper.nix#L1-L59
